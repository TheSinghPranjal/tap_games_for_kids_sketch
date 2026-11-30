import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Tap the biggest one!" (or the smallest) among the same thing in different sizes.
class BiggestScene extends QuizScene {
  BiggestScene(super.cfg);

  static const _sizes = [0.6, 0.85, 1.1, 1.4];

  @override
  Color get wash => Ink.purple;

  @override
  Question nextQuestion(int number) {
    final thing = rng.nextInt(objectCount);
    final n = ctx.simple ? 3 : 4;
    final sizes = ([0, 1, 2, 3]..shuffle(rng)).take(n).toList();
    final biggest = rng.nextBool();
    final target = biggest ? sizes.reduce((a, b) => a > b ? a : b) : sizes.reduce((a, b) => a < b ? a : b);
    final choices = [for (final s in sizes) thing * 10 + s];
    return Question(
      prompt: () => biggest ? tr.quizBiggest : tr.quizSmallest,
      choices: choices,
      answer: sizes.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(_sizes[kind % 10] * 1.3);
    drawObject(c, kind ~/ 10);
  }
}

final biggestSmallestGame = GameDefinition(
  gameId: 'biggest_smallest',
  name: (l) => l.gameSizesName,
  objective: (l) => l.gameSizesGoal,
  instructions: (l) => l.gameSizesHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.purple,
  assetManifest: const ['everyday-things'],
  create: BiggestScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.purple);
    for (final (fx, k) in [(0.2, 0.6), (0.45, 1.0), (0.78, 1.5)]) {
      Thumb.put(c, s, fx, 0.55, (c) => Things.ball(c, Ink.coral), scale: k);
    }
  },
);
