import 'common.dart';
import 'sort_scene.dart';

/// Bins: 0 dog, 1 bunny, 2 cat. Kinds: 0-1 dog food, 2-3 bunny food, 4-5 cat food.
void _food(Canvas c, int kind) => switch (kind) {
  0 => Things.bone(c),
  1 => Things.ball(c, Ink.coral, r: 14),
  2 => Things.carrot(c),
  3 => Nature.leaf(c, 34, width: 0.6),
  4 => Critters.fish(c, Ink.sky),
  _ => Things.milk(c),
};

/// Drag each snack to the pet that loves it.
class AnimalSnacksScene extends SortScene {
  AnimalSnacksScene(super.cfg);

  @override
  int get binCount => 3;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(66 + bin * 114.0, 490), width: 100, height: 130);

  @override
  int binOf(int kind) => kind ~/ 2;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 350);

  @override
  List<int> nextBatch() {
    final kinds = [for (var b = 0; b < 3; b++) b * 2 + rng.nextInt(2)];
    if (!ctx.simple) kinds.add(rng.nextInt(6));
    return kinds..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.3);
    _food(c, kind);
  }

  @override
  String wrongText(int bin) => tr.gameNotHungry;

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-10, 420, 380, 210), 4),
      fill: Ink.tint(Ink.mint),
      solid: true,
      hatch: Ink.mint,
      seed: 2,
    );
    Pen.text(c, tr.gameSnackTime, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 3; b++) {
      paintBin(c, b, bounce, glow, 'snack-pet-$b-${glow == b}', (c) {
        Pen.shape(c, Pen.oval(const Offset(0, 48), 40, 12), fill: Ink.coral, solid: true, seed: b + 2);
        c.save();
        c.translate(0, -6);
        c.scale(1.5);
        switch (b) {
          case 0:
            Farm.dog(c);
          case 1:
            Farm.bunny(c, mood: glow == b ? Mood.wow : Mood.happy);
          default:
            Farm.cat(c);
        }
        c.restore();
      });
    }
  }

  @override
  String get progressText => tr.progSnacks(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'snack-icon', s.center(Offset.zero), Things.carrot, scale: s.width / 64);
}

final animalSnacksGame = GameDefinition(
  gameId: 'animal_snacks',
  name: (l) => l.gameSnacksName,
  objective: (l) => l.gameSnacksGoal,
  instructions: (l) => l.gameSnacksHowTo,
  interactionType: Interaction.drag,
  accent: Ink.orange,
  assetManifest: const ['dog', 'bunny', 'cat', 'bone', 'carrot', 'fish', 'milk'],
  create: AnimalSnacksScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(c, s, 0.25, 0.6, Farm.dog, scale: 0.9);
    Thumb.put(c, s, 0.72, 0.62, Farm.bunny, scale: 0.9);
    Thumb.put(c, s, 0.5, 0.3, Things.bone, scale: 0.8);
  },
);
