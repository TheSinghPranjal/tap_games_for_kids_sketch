import 'dart:math' as math;

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'common.dart';
import 'learn_kit.dart';

class _Card {
  _Card(this.kind, this.center);
  final int kind;
  final Offset center;
  bool up = false, matched = false;

  /// 0 face down .. 1 face up, animated.
  double flip = 0;
}

/// Flip two cards at a time to find the matching animal pairs.
class MemoryMatchScene extends GameScene {
  MemoryMatchScene(this.cfg);
  final ScoreConfig cfg;

  var _cards = <_Card>[];
  final _open = <_Card>[];
  int pairs = 0, boards = 0;
  double? _closeIn, _nextBoardIn;

  @visibleForTesting
  List<(Offset, int)> get debugCards => [for (final c in _cards) (c.center, c.kind)];

  int get _cols => ctx.simple ? 2 : 3;
  int get _rows => ctx.simple ? 3 : 4;
  double get _cardW => ctx.simple ? 120 : 92;
  double get _cardH => ctx.simple ? 110 : 96;

  @override
  void setup() => _deal();

  void _deal() {
    final n = _cols * _rows ~/ 2;
    final animals = ([for (var i = 0; i < animalNames.length; i++) i]..shuffle(rng)).take(n);
    final kinds = [...animals, ...animals]..shuffle(rng);
    _cards = [
      for (var i = 0; i < kinds.length; i++)
        _Card(
          kinds[i],
          Offset(
            180 + (i % _cols - (_cols - 1) / 2) * (_cardW + 14),
            340 + (i ~/ _cols - (_rows - 1) / 2) * (_cardH + 14),
          ),
        ),
    ];
    _open.clear();
    _nextBoardIn = null;
  }

  @override
  void tick(double dt) {
    for (final c in _cards) {
      c.flip = (c.flip + (c.up ? dt : -dt) * 5).clamp(0, 1);
    }
    final close = _closeIn;
    if (close != null) {
      _closeIn = close - dt;
      if (_closeIn! <= 0) {
        for (final c in _open) {
          c.up = false;
        }
        _open.clear();
        _closeIn = null;
      }
    }
    final next = _nextBoardIn;
    if (next != null) {
      _nextBoardIn = next - dt;
      if (_nextBoardIn! <= 0 && !ended) _deal();
    }
  }

  @override
  void onTap(Offset p) {
    if (ended || _closeIn != null || _nextBoardIn != null) return;
    for (final card in _cards) {
      if (card.up || card.matched) continue;
      if ((card.center - p).dx.abs() > _cardW / 2 + ctx.hitPad / 2 ||
          (card.center - p).dy.abs() > _cardH / 2 + ctx.hitPad / 2) {
        continue;
      }
      card.up = true;
      _open.add(card);
      ctx.onSfx(Sfx.tap);
      if (_open.length == 2) _check();
      return;
    }
  }

  void _check() {
    final [a, b] = _open;
    if (a.kind != b.kind) {
      _closeIn = ctx.simple ? 1.2 : 0.9;
      ctx.onSfx(Sfx.soft);
      return;
    }
    a.matched = b.matched = true;
    _open.clear();
    pairs++;
    final mid = (a.center + b.center) / 2;
    score(cfg.base, 'pair-$boards-${a.kind}', mid);
    ctx.onSfx(Sfx.collect);
    fx
      ..burst(a.center, colors: const [Ink.yellow, Ink.mint])
      ..burst(b.center, colors: const [Ink.yellow, Ink.mint]);
    if (_cards.every((c) => c.matched)) {
      boards++;
      score(cfg.bonus, 'board-$boards', const Offset(180, 200));
      ctx.onSfx(Sfx.cheer);
      fx.confetti(const Offset(180, 220));
      _nextBoardIn = 1.6;
    }
  }

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world, wash: Ink.purple);
    Pen.text(c, tr.gameMemory, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paint(Canvas c) {
    for (final card in _cards) {
      // Flip by squashing horizontally through zero, then showing the other side.
      final sx = math.max(0.02, (card.flip * 2 - 1).abs());
      final faceUp = card.flip > 0.5;
      sprite(
        c,
        'memory-${faceUp ? 'front' : 'back'}-${_cardW.round()}',
        card.center,
        (c) {
          final r = Rect.fromCenter(center: Offset.zero, width: _cardW, height: _cardH);
          if (faceUp) {
            Pen.shape(c, Pen.rrect(r, 14), fill: Ink.cream, solid: true, seed: 4);
          } else {
            Pen.shape(c, Pen.rrect(r, 14), fill: Ink.purple, solid: true, hatch: Ink.shade(Ink.purple, 0.2), seed: 5);
            Pen.shape(c, Pen.star(Offset.zero, 18, 8), fill: Ink.yellow, solid: true, width: 1.6);
          }
        },
        sx: sx,
        opacity: card.matched ? 0.75 : 1,
      );
      if (faceUp) {
        sprite(
          c,
          'memory-animal-${card.kind}',
          card.center,
          (c) => drawAnimal(c, card.kind),
          sx: sx,
          scale: _cardW / 80,
        );
      }
    }
  }

  @override
  String get progressText => tr.progPairs(pairs);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(c, 'memory-icon', s.center(Offset.zero), (c) {
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-18, -16, 20, 28), 4), fill: Ink.purple, solid: true, width: 1.4);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-2, -12, 20, 28), 4), fill: Ink.cream, solid: true, width: 1.4);
  }, scale: s.width / 44);
}

final memoryMatchGame = GameDefinition(
  gameId: 'memory_match',
  name: (l) => l.gameMemoryName,
  objective: (l) => l.gameMemoryGoal,
  instructions: (l) => l.gameMemoryHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.purple,
  scoreConfig: const ScoreConfig(base: 4, bonus: 10),
  assetManifest: const ['cards', 'animals'],
  create: MemoryMatchScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.purple);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.22 + i * 0.28, 0.5, (c) {
        final r = Rect.fromCenter(center: Offset.zero, width: 46, height: 56);
        Pen.shape(c, Pen.rrect(r, 8), fill: i == 1 ? Ink.purple : Ink.cream, solid: true);
        if (i != 1) {
          c.scale(0.6);
          Farm.pig(c);
        }
      });
    }
  },
);
