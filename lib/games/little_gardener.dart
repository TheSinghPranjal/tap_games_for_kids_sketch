import 'common.dart';
import 'slot_scene.dart';

const _flowerColors = [Ink.coral, Ink.yellow, Ink.purple, Ink.pink, Ink.blue];

/// Drag seeds into the holes; a flower grows in each one.
class GardenerScene extends SlotScene {
  GardenerScene(super.cfg);

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final n = ctx.simple ? 3 : 5;
    final slots = [
      for (var i = 0; i < n; i++) Slot(Offset(180 + (i - (n - 1) / 2) * 64, i.isEven ? 330 : 380), radius: 26),
    ];
    return (slots, [for (var i = 0; i < n; i++) rng.nextInt(_flowerColors.length)]);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(40, 470, 320, 570);

  @override
  void drawPiece(Canvas c, int kind) {
    c.scale(1.1);
    Things.seedPacket(c, _flowerColors[kind]);
  }

  @override
  void drawFilled(Canvas c, Slot slot) {
    Things.dirtHole(c);
    c.translate(0, -4);
    Nature.stem(c, 46, seed: slot.filled! + 1);
    c.translate(0, -48);
    Nature.flower(c, _flowerColors[slot.filled!], r: 18, seed: slot.filled! + 1);
  }

  @override
  void drawSlot(Canvas c, Slot slot) => Things.dirtHole(c);

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world);
    c.save();
    c.translate(300, 80);
    Nature.sun(c, 30);
    c.restore();
    groundBand(c, const Rect.fromLTWH(0, 280, 360, 160), const Color(0xFFB98557), seed: 3, wobble: 4);
    groundBand(c, const Rect.fromLTWH(0, 440, 360, 180), Ink.tint(Ink.mint, 0.5), seed: 5);
    Pen.text(c, tr.gameGarden, const Offset(180, 150), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progFlowers(placed);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'garden-icon', s.center(Offset.zero), (c) => Nature.flower(c, Ink.coral, r: 16), scale: s.width / 44);
}

final littleGardenerGame = GameDefinition(
  gameId: 'little_gardener',
  name: (l) => l.gameGardenName,
  objective: (l) => l.gameGardenGoal,
  instructions: (l) => l.gameGardenHowTo,
  interactionType: Interaction.drag,
  accent: Ink.leaf,
  assetManifest: const ['seed-packet', 'dirt-hole', 'flower', 'stem'],
  create: GardenerScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(
      c,
      s,
      0.5,
      0.9,
      (c) => Pen.shape(
        c,
        Pen.rrect(const Rect.fromLTWH(-200, -20, 400, 40), 2),
        fill: const Color(0xFFB98557),
        solid: true,
      ),
    );
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.25 + i * 0.25, 0.42, (c) => Nature.flower(c, _flowerColors[i], r: 18));
    }
  },
);
