import 'common.dart';
import 'quiz_scene.dart';

/// "Find the triangle!" — tap the card with the named shape.
class ShapeFinderScene extends QuizScene {
  ShapeFinderScene(super.cfg);

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < (ctx.simple ? 4 : 8); i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindShape(ShapeKind.values[target].name),
      choices: choices,
      answer: choices.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) =>
      Learn.shape(c, ShapeKind.values[kind], Ink.bright[kind % 7], r: 34, face: true);
}

final shapeFinderGame = GameDefinition(
  gameId: 'shape_finder',
  name: (l) => l.gameShapeFinderName,
  objective: (l) => l.gameShapeFinderGoal,
  instructions: (l) => l.gameShapeFinderHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.blue,
  assetManifest: const ['shapes'],
  create: ShapeFinderScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    for (final (i, k) in [(0, ShapeKind.circle), (1, ShapeKind.triangle), (2, ShapeKind.star)]) {
      Thumb.put(c, s, 0.22 + i * 0.28, 0.5, (c) => Learn.shape(c, k, Ink.bright[i], r: 22, face: true));
    }
  },
);
