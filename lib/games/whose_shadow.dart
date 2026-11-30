import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Which shadow is mine?" — tap the shadow that matches the animal.
class WhoseShadowScene extends QuizScene {
  WhoseShadowScene(super.cfg);

  @override
  Color get wash => Ink.sand;

  @override
  double get promptHeight => 110;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < animalNames.length; i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, 3);
    return Question(prompt: () => tr.quizWhichShadow, choices: choices, answer: choices.indexOf(target), data: target);
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) =>
      sprite(c, 'shadow-quiz-${q.data}', area.center, (c) => drawAnimal(c, q.data), scale: 1.6);

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.5);
    Learn.silhouette(c, (c) => drawAnimal(c, kind));
  }
}

final whoseShadowGame = GameDefinition(
  gameId: 'whose_shadow',
  name: (l) => l.gameWhoseShadowName,
  objective: (l) => l.gameWhoseShadowGoal,
  instructions: (l) => l.gameWhoseShadowHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.pencil,
  assetManifest: const ['animals', 'silhouettes'],
  create: WhoseShadowScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.sand);
    Thumb.put(c, s, 0.3, 0.5, Farm.bunny);
    Thumb.put(c, s, 0.72, 0.5, (c) => Learn.silhouette(c, Farm.bunny));
  },
);
