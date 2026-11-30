import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "How many?" — count the fruit, then tap the matching number.
class CountScene extends QuizScene {
  CountScene(super.cfg);

  @override
  Color get wash => Ink.yellow;

  @override
  double get promptHeight => 150;

  @override
  Question nextQuestion(int number) {
    final max = ctx.simple ? 5 : 9;
    final count = 1 + rng.nextInt(max);
    final choices = choicesWith(rng, [for (var i = 1; i <= max; i++) i], count, 3);
    return Question(
      prompt: () => tr.quizHowMany,
      choices: choices,
      answer: choices.indexOf(count),
      data: count * 10 + rng.nextInt(fruitNames.length),
    );
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) {
    final count = q.data ~/ 10, fruit = q.data % 10;
    final spots = Learn.countLayout(count, gap: count > 6 ? 50 : 58);
    for (final o in spots) {
      sprite(c, 'count-fruit-$fruit', area.center + o, (c) => drawFruit(c, fruit), scale: count > 6 ? 0.9 : 1.1);
    }
  }

  @override
  void drawChoice(Canvas c, int kind) => Learn.tile(c, '$kind', Ink.bright[kind % 7]);
}

final countWithMeGame = GameDefinition(
  gameId: 'count_with_me',
  name: (l) => l.gameCountName,
  objective: (l) => l.gameCountGoal,
  instructions: (l) => l.gameCountHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.yellow,
  assetManifest: const ['fruit', 'number-tiles'],
  create: CountScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.yellow);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.2 + i * 0.16, 0.35, Props.apple, scale: 0.6);
    }
    Thumb.put(c, s, 0.75, 0.6, (c) => Learn.tile(c, '3', Ink.blue), scale: 0.7);
  },
);
