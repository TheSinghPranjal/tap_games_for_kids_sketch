import 'common.dart';
import 'quiz_scene.dart';

/// "Find number 7" — the number is shown with dots to count, too.
class NumberHuntScene extends QuizScene {
  NumberHuntScene(super.cfg);

  @override
  Color get wash => Ink.mint;

  @override
  double get promptHeight => 100;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 1; i <= (ctx.simple ? 5 : 10); i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindNumber(target),
      choices: choices,
      answer: choices.indexOf(target),
      data: target,
    );
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) {
    final spots = Learn.countLayout(q.data, gap: 26);
    for (final o in spots) {
      Pen.dot(c, area.center + o, 9, Ink.coral);
    }
  }

  @override
  void drawChoice(Canvas c, int kind) => Learn.tile(c, '$kind', Ink.bright[kind % 7]);
}

final numberHuntGame = GameDefinition(
  gameId: 'number_hunt',
  name: (l) => l.gameNumbersName,
  objective: (l) => l.gameNumbersGoal,
  instructions: (l) => l.gameNumbersHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.mint,
  assetManifest: const ['number-tiles'],
  create: NumberHuntScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    for (final (i, g) in [(0, '1'), (1, '2'), (2, '3')]) {
      Thumb.put(c, s, 0.22 + i * 0.28, 0.5, (c) => Learn.tile(c, g, Ink.bright[i + 2]), scale: 0.75);
    }
  },
);
