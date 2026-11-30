import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Which one is different?" — every card matches except one.
class OddOneOutScene extends QuizScene {
  OddOneOutScene(super.cfg);

  @override
  Color get wash => Ink.orange;

  @override
  Question nextQuestion(int number) {
    final same = rng.nextInt(objectCount);
    var odd = rng.nextInt(objectCount - 1);
    if (odd >= same) odd++;
    final n = ctx.simple ? 3 : 4;
    final at = rng.nextInt(n);
    final choices = [for (var i = 0; i < n; i++) i == at ? odd : same];
    return Question(prompt: () => tr.quizOddOne, choices: choices, answer: at);
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.4);
    drawObject(c, kind);
  }
}

final oddOneOutGame = GameDefinition(
  gameId: 'odd_one_out',
  name: (l) => l.gameOddOneName,
  objective: (l) => l.gameOddOneGoal,
  instructions: (l) => l.gameOddOneHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.orange,
  assetManifest: const ['everyday-things'],
  create: OddOneOutScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.orange);
    Thumb.put(c, s, 0.2, 0.5, Props.apple);
    Thumb.put(c, s, 0.45, 0.5, Props.apple);
    Thumb.put(c, s, 0.72, 0.5, Things.carrot);
  },
);
