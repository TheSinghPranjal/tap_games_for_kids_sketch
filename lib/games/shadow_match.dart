import 'common.dart';
import 'slot_scene.dart';

void _draw(Canvas c, int kind) => switch (kind) {
  0 => Farm.cat(c),
  1 => Farm.dog(c),
  2 => Farm.bunny(c),
  3 => Farm.duck(c),
  4 => Farm.pig(c),
  5 => Props.apple(c),
  6 => Props.teddy(c),
  7 => Critters.penguin(c),
  8 => Critters.frog(c),
  9 => Things.carrot(c),
  10 => Nature.starShape(c, 22, face: false),
  _ => Things.kite(c, Ink.coral),
};

/// Drag each picture onto its matching shadow.
class ShadowMatchScene extends SlotScene {
  ShadowMatchScene(super.cfg);

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final n = ctx.simple ? 3 : 4;
    final kinds = ([for (var i = 0; i < 12; i++) i]..shuffle(rng)).take(n).toList();
    final xs = [for (var i = 0; i < n; i++) 180 + (i - (n - 1) / 2) * (n == 3 ? 110.0 : 84.0)];
    final order = [...kinds]..shuffle(rng);
    return ([for (var i = 0; i < n; i++) Slot(Offset(xs[i], 250), accepts: order[i])], kinds);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(60, 420, 300, 540);

  @override
  Offset? trayPosition(int index, int count) =>
      Offset(180 + (index - (count - 1) / 2) * (count == 3 ? 110.0 : 84.0), 470 + (index.isOdd ? 40 : 0));

  @override
  void drawPiece(Canvas c, int kind) {
    c.scale(1.35);
    _draw(c, kind);
  }

  @override
  void drawSlot(Canvas c, Slot slot) {
    c.scale(1.35);
    Learn.silhouette(c, (c) => _draw(c, slot.accepts!));
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(14, 160, 332, 180), 22),
      fill: Ink.tint(Ink.sand, 0.6),
      solid: true,
      seed: 3,
    );
    Pen.text(c, tr.gameFindShadow, const Offset(180, 80), size: 26, maxWidth: 320);
  }

  @override
  String get progressText => tr.progMatched(placed);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'shadow-icon', s.center(Offset.zero), (c) => Learn.silhouette(c, Farm.cat), scale: s.width / 60);
}

final shadowMatchGame = GameDefinition(
  gameId: 'shadow_match',
  name: (l) => l.gameShadowName,
  objective: (l) => l.gameShadowGoal,
  instructions: (l) => l.gameShadowHowTo,
  interactionType: Interaction.drag,
  accent: Ink.pencil,
  assetManifest: const ['silhouettes', 'farm-animals', 'props'],
  create: ShadowMatchScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.sand);
    Thumb.put(c, s, 0.3, 0.5, (c) => Learn.silhouette(c, Farm.cat), scale: 1.1);
    Thumb.put(c, s, 0.7, 0.5, Farm.cat, scale: 1.1);
  },
);
