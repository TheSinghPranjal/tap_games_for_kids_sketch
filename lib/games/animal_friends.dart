import 'common.dart';
import 'learn_kit.dart';
import 'quiz_scene.dart';

/// "Where is the cow?" — tap the named animal.
class AnimalFriendsScene extends QuizScene {
  AnimalFriendsScene(super.cfg);

  @override
  Color get wash => Ink.mint;

  @override
  Question nextQuestion(int number) {
    final pool = [for (var i = 0; i < animalNames.length; i++) i];
    final target = pick(pool);
    final choices = choicesWith(rng, pool, target, ctx.simple ? 3 : 4);
    return Question(
      prompt: () => tr.quizFindAnimal(animalNames[target]),
      choices: choices,
      answer: choices.indexOf(target),
    );
  }

  @override
  void drawChoice(Canvas c, int kind) {
    c.scale(1.5);
    drawAnimal(c, kind);
  }
}

final animalFriendsGame = GameDefinition(
  gameId: 'animal_friends',
  name: (l) => l.gameAnimalsName,
  objective: (l) => l.gameAnimalsGoal,
  instructions: (l) => l.gameAnimalsHowTo,
  interactionType: Interaction.tap,
  category: GameCategory.others,
  accent: Ink.mint,
  assetManifest: const ['farm-animals', 'critters'],
  create: AnimalFriendsScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(c, s, 0.22, 0.55, Farm.cow, scale: 0.9);
    Thumb.put(c, s, 0.5, 0.5, Farm.pig, scale: 0.9);
    Thumb.put(c, s, 0.78, 0.55, Farm.cat, scale: 0.9);
  },
);
