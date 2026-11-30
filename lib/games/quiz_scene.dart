import 'dart:math' as math;

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'common.dart';

/// One question: a prompt, picture cards to choose from and the right one.
class Question {
  Question({required this.prompt, required this.choices, required this.answer, this.data = 0});

  /// Looked up when painted, so it follows the player's language.
  final String Function() prompt;

  /// Choice kinds, drawn by [QuizScene.drawChoice].
  final List<int> choices;

  /// Index into [choices].
  final int answer;

  /// Extra value for [QuizScene.paintPrompt] (a count, a pattern seed...).
  final int data;
}

class _Card {
  _Card(this.kind, this.center);
  final int kind;
  final Offset center;
  bool wrong = false;
  double shake = 1;
}

/// Shared rules for the learning games: a question with picture cards. The
/// right card scores [ScoreConfig.base]; every [streakForBonus] right answers
/// in a row add [ScoreConfig.bonus]. Wrong cards wiggle and fade, with no
/// penalty, and the right card starts to glow as a hint for pre-readers.
abstract class QuizScene extends GameScene {
  QuizScene(this.cfg);
  final ScoreConfig cfg;

  // ---- provided by each game ---------------------------------------------

  Question nextQuestion(int number);

  /// Draws a choice card's picture around the origin (fits in ~90x90).
  void drawChoice(Canvas c, int kind);

  /// Optional picture under the prompt text (count these, mix these...).
  void paintPrompt(Canvas c, Rect area, Question q) {}

  /// Background colour wash for this game.
  Color get wash => Ink.sky;

  /// Height of the prompt picture area; 0 for text-only questions.
  double get promptHeight => 0;

  int get streakForBonus => 5;

  // ---- state ----------------------------------------------------------------

  late Question question;
  var _cards = <_Card>[];
  int right = 0, streak = 0, asked = 0, _wrongTries = 0;
  double _qTime = 0;
  double? _nextIn;

  bool get _hinting => _wrongTries >= 2 || _qTime > (ctx.simple ? 4 : 6);

  @visibleForTesting
  List<(Offset, int)> get debugCards => [for (final c in _cards) (c.center, c.kind)];

  @visibleForTesting
  Offset get debugAnswer => _cards[question.answer].center;

  @override
  void setup() => _ask();

  /// Card edge length, sized to fill the space under the prompt.
  double cardSize = 150;

  void _ask() {
    question = nextQuestion(asked++);
    _qTime = 0;
    _wrongTries = 0;
    _nextIn = null;
    final n = question.choices.length;
    // Big cards, centred in the space below the prompt: a row of two, or a
    // 2x2 grid (three cards leave the bottom-right gap centred).
    final top = 150 + promptHeight;
    const bottom = 600.0;
    final mid = (top + bottom) / 2;
    cardSize = n <= 2 ? 150 : math.min(150, (bottom - top - 20) / 2);
    final dy = cardSize / 2 + 10;
    final centers = switch (n) {
      2 => [Offset(95, mid), Offset(265, mid)],
      3 => [Offset(95, mid - dy), Offset(265, mid - dy), Offset(180, mid + dy)],
      _ => [Offset(95, mid - dy), Offset(265, mid - dy), Offset(95, mid + dy), Offset(265, mid + dy)],
    };
    _cards = [for (var i = 0; i < n; i++) _Card(question.choices[i], centers[i])];
  }

  @override
  void tick(double dt) {
    _qTime += dt;
    for (final c in _cards) {
      c.shake = (c.shake + dt * 2.5).clamp(0, 1);
    }
    final n = _nextIn;
    if (n != null) {
      _nextIn = n - dt;
      if (_nextIn! <= 0 && !ended) _ask();
    }
  }

  @override
  void onTap(Offset p) {
    if (ended || _nextIn != null) return;
    final half = cardSize / 2 + ctx.hitPad;
    for (var i = 0; i < _cards.length; i++) {
      final card = _cards[i];
      if (card.wrong || (card.center - p).dx.abs() > half || (card.center - p).dy.abs() > half) continue;
      if (i == question.answer) {
        right++;
        streak++;
        score(cfg.base, 'q-$asked', card.center);
        ctx.onSfx(Sfx.collect);
        fx
          ..burst(card.center, colors: const [Ink.yellow, Ink.mint, Ink.coral])
          ..ring(card.center, radius: cardSize * 0.6, color: Ink.mint);
        if (streak % streakForBonus == 0) {
          score(cfg.bonus, 'streak-$asked', const Offset(180, 140));
          ctx.onSfx(Sfx.cheer);
          fx.confetti(const Offset(180, 160));
        }
        _nextIn = 0.9;
      } else {
        card
          ..wrong = true
          ..shake = 0;
        _wrongTries++;
        streak = 0;
        ctx.onSfx(Sfx.soft);
      }
      return;
    }
  }

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world, wash: wash);
  }

  @override
  void paint(Canvas c) {
    // Prompt banner.
    final banner = Rect.fromCenter(center: const Offset(180, 92), width: 330, height: 76);
    sprite(c, 'quiz-banner', banner.center, (c) {
      Pen.shape(
        c,
        Pen.rrect(Rect.fromCenter(center: Offset.zero, width: banner.width, height: banner.height), 22),
        fill: Ink.white,
        solid: true,
        seed: 4,
      );
    });
    Pen.text(c, question.prompt(), banner.center, size: 24, maxWidth: banner.width - 30);
    if (promptHeight > 0) {
      paintPrompt(c, Rect.fromLTWH(20, 140, 320, promptHeight), question);
    }
    final done = _nextIn != null;
    for (var i = 0; i < _cards.length; i++) {
      final card = _cards[i];
      final isAnswer = i == question.answer;
      final glow = isAnswer && (done || _hinting);
      final pulse = done ? 1.0 : 0.55 + 0.45 * math.sin(_qTime * 5).abs();
      final s = cardSize;
      if (glow) {
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: card.center, width: s + 18, height: s + 18),
            const Radius.circular(26),
          ),
          Pen.fillPaint((done ? Ink.mint : Ink.yellow).withValues(alpha: 0.5 * pulse)),
        );
      }
      final shake = card.shake < 1 ? math.sin(card.shake * math.pi * 6) * (1 - card.shake) * 10 : 0.0;
      final pop = Flight.ease((_qTime * 3 - i * 0.25).clamp(0.0, 1.0));
      final bounce = done && isAnswer ? 1 + 0.08 * math.sin(_nextIn! * 14) : 1.0;
      sprite(
        c,
        'quiz-card-${s.round()}',
        card.center + Offset(shake, 0),
        (c) => Pen.shape(
          c,
          Pen.rrect(Rect.fromCenter(center: Offset.zero, width: s, height: s), 20),
          fill: Ink.cream,
          solid: true,
          seed: 7,
        ),
        scale: pop * bounce,
        opacity: card.wrong ? 0.45 : 1,
      );
      sprite(
        c,
        '$runtimeType-choice-${card.kind}',
        card.center + Offset(shake, 0),
        (c) => drawChoice(c, card.kind),
        scale: pop * bounce * s / 124,
        opacity: card.wrong ? 0.35 : 1,
      );
    }
  }

  @override
  String get progressText => tr.progRight(right);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(
    c,
    'quiz-icon',
    s.center(Offset.zero),
    (c) => Pen.shape(c, Pen.star(Offset.zero, 18, 8), fill: Ink.yellow, solid: true, hatch: Ink.gold),
    scale: s.width / 44,
  );
}

/// Picks [n] distinct values from [pool] that include [must], shuffled.
List<T> choicesWith<T>(math.Random rng, List<T> pool, T must, int n) {
  final others = [...pool.where((p) => p != must)]..shuffle(rng);
  return [must, ...others.take(n - 1)]..shuffle(rng);
}
