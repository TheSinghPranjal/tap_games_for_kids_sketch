import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Find the banana!" — tap the named fruit.
class YummyFruitsScene extends QuizScene {
  YummyFruitsScene(super.cfg);

  @override
  Color get wash => Ink.orange;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < fruitNames.length; i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindFruit(fruitNames[target]),
      choices: choices,
      answer: choices.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.7);
    drawFruit(c, kind);
  }
}

final yummyFruitsGame = GameDefinition(
  gameId: 'yummy_fruits',
  name: (l) => l.gameFruitsName,
  objective: (l) => l.gameFruitsGoal,
  instructions: (l) => l.gameFruitsHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.orange,
  assetManifest: const ['fruit'],
  create: YummyFruitsScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.orange);
    Thumb.put(c, s, 0.22, 0.5, Props.banana);
    Thumb.put(c, s, 0.5, 0.5, Things.strawberry);
    Thumb.put(c, s, 0.78, 0.5, Things.watermelon);
  },
);
