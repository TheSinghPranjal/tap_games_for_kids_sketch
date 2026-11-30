import 'common.dart';
import 'quiz_scene.dart';

/// "Which one is green?" — tap the paint splat of the named colour.
class ColorFinderScene extends QuizScene {
  ColorFinderScene(super.cfg);

  @override
  Color get wash => Ink.pink;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < (ctx.simple ? 4 : 8); i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindColor(Crayon.values[target].name),
      choices: choices,
      answer: choices.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.3);
    Learn.splat(c, Crayon.values[kind].color, seed: kind + 1);
  }
}

final colorFinderGame = GameDefinition(
  gameId: 'color_finder',
  name: (l) => l.gameColorFinderName,
  objective: (l) => l.gameColorFinderGoal,
  instructions: (l) => l.gameColorFinderHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.pink,
  assetManifest: const ['paint-splats'],
  create: ColorFinderScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.pink);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.22 + i * 0.28, 0.5, (c) => Learn.splat(c, Crayon.values[i].color, seed: i + 1), scale: 0.8);
    }
  },
);
