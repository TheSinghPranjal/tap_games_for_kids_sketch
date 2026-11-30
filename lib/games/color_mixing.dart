import 'common.dart';
import 'quiz_scene.dart';

/// (first, second, result) for each mix.
const _mixes = [
  (Crayon.red, Crayon.yellow, Crayon.orange),
  (Crayon.red, Crayon.blue, Crayon.purple),
  (Crayon.blue, Crayon.yellow, Crayon.green),
];

/// "Mix the colours!" — red and yellow make... tap the colour they make.
class ColorMixScene extends QuizScene {
  ColorMixScene(super.cfg);

  @override
  Color get wash => Ink.purple;

  @override
  double get promptHeight => 110;

  @override
  Question nextQuestion(int number) {
    final mix = rng.nextInt(_mixes.length);
    final result = _mixes[mix].$3.index;
    final pool = [Crayon.orange, Crayon.purple, Crayon.green, Crayon.brown, Crayon.pink].map((c) => c.index).toList();
    final choices = choicesWith(rng, pool, result, 3);
    return Question(prompt: () => tr.quizMix, choices: choices, answer: choices.indexOf(result), data: mix);
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) {
    final (a, b, _) = _mixes[q.data];
    final mid = area.center;
    sprite(c, 'mix-a-${a.index}', mid + const Offset(-100, 0), (c) => Learn.splat(c, a.color, seed: 2));
    Pen.text(c, '+', mid + const Offset(-50, 0), size: 40);
    sprite(c, 'mix-b-${b.index}', mid, (c) => Learn.splat(c, b.color, seed: 3));
    Pen.text(c, '=', mid + const Offset(50, 0), size: 40);
    Pen.text(c, '?', mid + const Offset(100, 0), size: 48, color: Ink.coral);
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.3);
    Learn.splat(c, Crayon.values[kind].color, seed: kind + 1);
  }
}

final colorMixingGame = GameDefinition(
  gameId: 'color_mixing',
  name: (l) => l.gameColorMixName,
  objective: (l) => l.gameColorMixGoal,
  instructions: (l) => l.gameColorMixHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.purple,
  assetManifest: const ['paint-splats'],
  create: ColorMixScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.purple);
    Thumb.put(c, s, 0.2, 0.5, (c) => Learn.splat(c, Crayon.red.color), scale: 0.6);
    Thumb.put(c, s, 0.5, 0.5, (c) => Learn.splat(c, Crayon.yellow.color, seed: 2), scale: 0.6);
    Thumb.put(c, s, 0.8, 0.5, (c) => Learn.splat(c, Crayon.orange.color, seed: 3), scale: 0.75);
  },
);
