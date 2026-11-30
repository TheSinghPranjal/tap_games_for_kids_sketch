import 'common.dart';
import 'quiz_scene.dart';

/// "Who feels happy?" — tap the face showing the named feeling.
class FeelingsScene extends QuizScene {
  FeelingsScene(super.cfg);

  @override
  Color get wash => Ink.yellow;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < Feeling.values.length; i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFeeling(Feeling.values[target].name),
      choices: choices,
      answer: choices.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.3);
    Learn.feeling(c, Feeling.values[kind]);
  }
}

final feelingsFacesGame = GameDefinition(
  gameId: 'feelings_faces',
  name: (l) => l.gameFeelingsName,
  objective: (l) => l.gameFeelingsGoal,
  instructions: (l) => l.gameFeelingsHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.yellow,
  assetManifest: const ['feeling-faces'],
  create: FeelingsScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.yellow);
    for (final (i, f) in [(0, Feeling.happy), (1, Feeling.sad), (2, Feeling.surprised)]) {
      Thumb.put(c, s, 0.2 + i * 0.3, 0.5, (c) => Learn.feeling(c, f), scale: 0.7);
    }
  },
);
