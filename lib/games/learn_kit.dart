import 'common.dart';

/// Picture pools shared by the learning games. Each pool pairs a drawing
/// with the `name` used in the localized prompts (ICU `select` keys).

const animalNames = [
  'cat',
  'dog',
  'bunny',
  'duck',
  'pig',
  'cow',
  'sheep',
  'fish',
  'bee',
  'penguin',
  'frog',
  'turtle',
  'owl',
  'ladybug',
];

void drawAnimal(Canvas c, int i) => switch (i) {
  0 => Farm.cat(c),
  1 => Farm.dog(c),
  2 => Farm.bunny(c),
  3 => Farm.duck(c),
  4 => Farm.pig(c),
  5 => Farm.cow(c),
  6 => Farm.sheep(c),
  7 => Critters.fish(c, Ink.orange),
  8 => Critters.bee(c),
  9 => Critters.penguin(c),
  10 => Critters.frog(c),
  11 => Critters.turtle(c, Ink.mint),
  12 => Critters.owl(c, Ink.purple),
  _ => Critters.ladybug(c),
};

const fruitNames = ['apple', 'banana', 'orange', 'grapes', 'strawberry', 'watermelon', 'pear', 'cherries'];

void drawFruit(Canvas c, int i) => switch (i) {
  0 => Props.apple(c),
  1 => Props.banana(c),
  2 => Props.orange(c),
  3 => Props.grapes(c),
  4 => Things.strawberry(c),
  5 => Things.watermelon(c),
  6 => Things.pear(c),
  _ => Things.cherries(c),
};

/// Mixed everyday things for size, shadow and odd-one-out games.
const objectCount = 12;

void drawObject(Canvas c, int i) => switch (i) {
  0 => Props.apple(c),
  1 => Props.teddy(c),
  2 => Things.ball(c, Ink.coral),
  3 => Farm.duck(c),
  4 => Nature.starShape(c, 22),
  5 => Things.carrot(c),
  6 => Farm.cat(c),
  7 => Critters.fish(c, Ink.orange),
  8 => Things.kite(c, Ink.blue),
  9 => Props.toyCar(c),
  10 => Nature.flower(c, Ink.pink),
  _ => Things.beachBall(c),
};
