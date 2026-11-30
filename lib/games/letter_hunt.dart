import 'common.dart';
import 'quiz_scene.dart';

const _letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

/// "Find the letter B" — the letter is shown big, so pre-readers can match it.
class LetterHuntScene extends QuizScene {
  LetterHuntScene(super.cfg);

  @override
  double get promptHeight => 100;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < (ctx.simple ? 6 : 26); i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindLetter(_letters[target]),
      choices: choices,
      answer: choices.indexOf(target),
      data: target,
    );
  }

  @override
  void paintPrompt(Canvas c, Rect area, Question q) =>
      Pen.text(c, _letters[q.data], area.center, size: 64, color: Ink.coral);

  @override
  void drawChoice(Canvas c, int kind) => Learn.tile(c, _letters[kind], Ink.bright[kind % 7]);
}

final letterHuntGame = GameDefinition(
  gameId: 'letter_hunt',
  name: (l) => l.gameLettersName,
  objective: (l) => l.gameLettersGoal,
  instructions: (l) => l.gameLettersHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.coral,
  assetManifest: const ['letter-blocks'],
  create: LetterHuntScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    for (final (i, g) in [(0, 'A'), (1, 'B'), (2, 'C')]) {
      Thumb.put(c, s, 0.22 + i * 0.28, 0.5, (c) => Learn.tile(c, g, Ink.bright[i]), scale: 0.75);
    }
  },
);
