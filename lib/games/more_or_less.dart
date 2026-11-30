import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Which plate has more?" (or fewer) — compare two groups.
class MoreOrLessScene extends QuizScene {
  MoreOrLessScene(super.cfg);

  @override
  Color get wash => Ink.coral;

  @override
  Question nextQuestion(int number) {
    final fruit = rng.nextInt(fruitNames.length);
    final a = 1 + rng.nextInt(ctx.simple ? 3 : 5);
    final b = a + 1 + rng.nextInt(ctx.simple ? 2 : 3);
    final more = rng.nextBool();
    final choices = [a * 10 + fruit, b * 10 + fruit]..shuffle(rng);
    final target = more ? b * 10 + fruit : a * 10 + fruit;
    return Question(prompt: () => more ? tr.quizMore : tr.quizFewer, choices: choices, answer: choices.indexOf(target));
  }

  @override
  void drawChoice(Canvas c, int kind) {
    final count = kind ~/ 10, fruit = kind % 10;
    Pen.shape(c, Pen.oval(Offset.zero, 54, 50), fill: Ink.white, solid: true, seed: 3);
    for (final o in Learn.countLayout(count, gap: count > 4 ? 30 : 36)) {
      c.save();
      c.translate(o.dx, o.dy);
      c.scale(count > 4 ? 0.6 : 0.75);
      drawFruit(c, fruit);
      c.restore();
    }
  }
}

final moreOrLessGame = GameDefinition(
  gameId: 'more_or_less',
  name: (l) => l.gameMoreLessName,
  objective: (l) => l.gameMoreLessGoal,
  instructions: (l) => l.gameMoreLessHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.coral,
  assetManifest: const ['plates', 'fruit'],
  create: MoreOrLessScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.coral);
    Thumb.put(c, s, 0.28, 0.5, Things.strawberry, scale: 0.8);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.6 + i * 0.12, 0.45 + (i % 2) * 0.15, Things.strawberry, scale: 0.6);
    }
  },
);
