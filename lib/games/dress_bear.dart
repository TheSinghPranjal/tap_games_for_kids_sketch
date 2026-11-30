import 'common.dart';
import 'slot_scene.dart';

const _outfits = [
  [Ink.coral, Ink.blue],
  [Ink.purple, Ink.yellow],
  [Ink.mint, Ink.pink],
];

/// Kinds: outfit * 10 + item (0 beanie, 1 sunglasses, 2 scarf, 3 boots).
void _item(Canvas c, int kind) {
  final o = _outfits[kind ~/ 10 % 3];
  switch (kind % 10) {
    case 0:
      Things.beanie(c, o[0]);
    case 1:
      Things.sunglasses(c);
    case 2:
      Things.scarf(c, o[1]);
    default:
      Things.boots(c, o[0]);
  }
}

/// A big teddy drawn at full size (scaling the small one would also thicken
/// its pencil lines). Head, scarf line and feet line up with the slots.
void _bigBear(Canvas c) {
  const fur = Ink.brown;
  for (final s in [-1.0, 1.0]) {
    Pen.shape(
      c,
      Pen.circle(Offset(180 + s * 50, 222), 22),
      fill: fur,
      solid: true,
      hatch: Ink.shade(fur, 0.2),
      seed: 3,
    );
    Pen.dot(c, Offset(180 + s * 50, 222), 10, Ink.tint(Ink.pink, 0.3));
    c.save();
    c.translate(180 + s * 64, 372);
    c.rotate(s * -0.5);
    Pen.shape(c, Pen.oval(Offset.zero, 20, 40), fill: fur, solid: true, hatch: Ink.shade(fur, 0.2), seed: 4);
    c.restore();
  }
  Pen.shape(c, Pen.oval(const Offset(180, 392), 62, 66), fill: fur, solid: true, hatch: Ink.shade(fur, 0.2), seed: 5);
  Pen.shape(
    c,
    Pen.oval(const Offset(180, 400), 36, 40),
    fill: Ink.tint(Ink.sand, 0.4),
    solid: true,
    width: 1.8,
    seed: 6,
  );
  Pen.shape(c, Pen.circle(const Offset(180, 268), 60), fill: fur, solid: true, hatch: Ink.shade(fur, 0.2), seed: 7);
  Pen.shape(c, Pen.oval(const Offset(180, 292), 24, 18), fill: Ink.cream, solid: true, width: 1.8, seed: 8);
  Pen.shape(c, Pen.oval(const Offset(180, 284), 8, 6), fill: Ink.pencil, solid: true, width: 1.2);
  Pen.face(c, const Offset(180, 266), 56);
}

/// Drag the clothes onto the teddy bear to dress it for a walk.
class DressBearScene extends SlotScene {
  DressBearScene(super.cfg);

  static const _spots = [Offset(180, 222), Offset(180, 268), Offset(180, 322), Offset(180, 436)];

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final outfit = round % 3;
    final items = ctx.simple ? [0, 2, 3] : [0, 1, 2, 3];
    return (
      [for (final i in items) Slot(_spots[i], accepts: outfit * 10 + i, radius: 34)],
      [for (final i in items) outfit * 10 + i],
    );
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(20, 140, 340, 560);

  @override
  Offset? trayPosition(int index, int count) => Offset(index.isEven ? 50 : 310, 220 + (index ~/ 2) * 170.0);

  @override
  void drawPiece(Canvas c, int kind) {
    c.scale(1.5);
    _item(c, kind);
  }

  @override
  void drawFilled(Canvas c, Slot slot) {
    c.scale(slot.filled! % 10 == 3 ? 2.2 : 2);
    _item(c, slot.filled!);
  }

  @override
  void drawSlot(Canvas c, Slot slot) =>
      c.drawCircle(Offset.zero, 12, Pen.fillPaint(Ink.yellow.withValues(alpha: 0.35)));

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-10, 470, 380, 160), 4),
      fill: Ink.tint(Ink.pink, 0.4),
      solid: true,
      hatch: Ink.pink,
      seed: 2,
    );
    _bigBear(c);
    Pen.text(c, tr.gameDressBear, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progOutfits(rounds);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'bear-icon', s.center(Offset.zero), Props.teddy, scale: s.width / 50);
}

final dressBearGame = GameDefinition(
  gameId: 'dress_bear',
  name: (l) => l.gameDressBearName,
  objective: (l) => l.gameDressBearGoal,
  instructions: (l) => l.gameDressBearHowTo,
  interactionType: Interaction.drag,
  accent: Ink.brown,
  scoreConfig: const ScoreConfig(bonus: 8),
  assetManifest: const ['teddy', 'beanie', 'sunglasses', 'scarf', 'boots'],
  create: DressBearScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.pink);
    Thumb.put(c, s, 0.5, 0.62, Props.teddy, scale: 1.6);
    Thumb.put(c, s, 0.5, 0.18, (c) => Things.beanie(c, Ink.coral), scale: 0.8);
  },
);
