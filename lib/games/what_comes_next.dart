import 'common.dart';
import 'quiz_scene.dart';

/// Pattern pieces: shape (0-3) * 4 + colour (0-3).
const _shapes = [ShapeKind.circle, ShapeKind.square, ShapeKind.triangle, ShapeKind.star];
const _colors = [Ink.coral, Ink.blue, Ink.yellow, Ink.mint];

void _piece(Canvas c, int p) => Learn.shape(c, _shapes[p ~/ 4], _colors[p % 4]);

/// "What comes next?" — finish the repeating pattern.
class WhatNextScene extends QuizScene {
  WhatNextScene(super.cfg);

  final _sequences = <int, List<int>>{};

  @override
  Color get wash => Ink.blue;

  @override
  double get promptHeight => 90;

  @override
  Question nextQuestion(int number) {
    final period = ctx.simple ? 2 : 2 + rng.nextInt(2);
    final unit = ([for (var i = 0; i < 16; i++) i]..shuffle(rng)).take(period).toList();
    final shown = [for (var i = 0; i < 5; i++) unit[i % period]];
    final answer = unit[5 % period];
    final choices = choicesWith(rng, [for (var i = 0; i < 16; i++) i], answer, 3);
    _sequences
      ..clear()
      ..[number] = shown;
    return Question(prompt: () => tr.quizWhatNext, choices: choices, answer: choices.indexOf(answer), data: number);
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) {
    final shown = _sequences[q.data] ?? const [];
    for (var i = 0; i < 6; i++) {
      final at = Offset(area.left + 28 + i * 53, area.center.dy);
      if (i < shown.length) {
        sprite(c, 'next-piece-${shown[i]}', at, (c) => _piece(c, shown[i]), scale: 0.75);
      } else {
        sprite(c, 'next-gap', at, (c) {
          Pen.shape(
            c,
            Pen.rrect(Rect.fromCenter(center: Offset.zero, width: 46, height: 46), 10),
            fill: Ink.white,
            solid: true,
            width: 1.8,
          );
          Pen.text(c, '?', Offset.zero, size: 28, color: Ink.coral);
        });
      }
    }
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.3);
    _piece(c, kind);
  }
}

final whatComesNextGame = GameDefinition(
  gameId: 'what_comes_next',
  name: (l) => l.gameWhatNextName,
  objective: (l) => l.gameWhatNextGoal,
  instructions: (l) => l.gameWhatNextHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.blue,
  assetManifest: const ['shapes'],
  create: WhatNextScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    for (var i = 0; i < 4; i++) {
      Thumb.put(c, s, 0.14 + i * 0.24, 0.5, (c) => _piece(c, i.isEven ? 0 : 9), scale: 0.65);
    }
  },
);
