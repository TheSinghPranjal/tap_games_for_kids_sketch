import 'common.dart';
import 'slot_scene.dart';

/// Kinds: 0 big ball, 1 middle ball, 2 head, 3 hat, 4 carrot nose, 5 scarf.
const _radius = [52.0, 40.0, 30.0];

void _part(Canvas c, int kind) => switch (kind) {
  0 || 1 || 2 => Pen.shape(
    c,
    Pen.circle(Offset.zero, _radius[kind]),
    fill: Ink.white,
    solid: true,
    hatch: Ink.tint(Ink.sky, 0.3),
    seed: kind + 2,
  ),
  3 => Things.topHat(c),
  4 => () {
    c.rotate(-1.5708);
    c.scale(0.9);
    Things.carrot(c);
  }(),
  _ => Things.scarf(c, Ink.coral),
};

/// Drag the snowballs, hat, scarf and carrot nose to build a snowman.
class SnowmanScene extends SlotScene {
  SnowmanScene(super.cfg);

  static const _spots = [
    Offset(180, 470),
    Offset(180, 382),
    Offset(180, 316),
    Offset(180, 268),
    Offset(198, 320),
    Offset(180, 352),
  ];

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final kinds = ctx.simple ? [0, 1, 2, 3] : [0, 1, 2, 3, 4, 5];
    return ([for (final k in kinds) Slot(_spots[k], accepts: k, radius: k < 3 ? _radius[k] - 6 : 22)], kinds);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(20, 140, 340, 560);

  @override
  Offset? trayPosition(int index, int count) => Offset(index.isEven ? 62 : 298, 190 + (index ~/ 2) * 130.0);

  @override
  void drawPiece(Canvas c, int kind) => _part(c, kind);

  @override
  void drawSlot(Canvas c, Slot slot) {
    final k = slot.accepts!;
    if (k < 3) {
      Pen.stroke(c, Pen.circle(Offset.zero, _radius[k]), ink: Ink.sky, width: 2);
    } else {
      Learn.silhouette(c, (c) => _part(c, k), color: Ink.tint(Ink.sky, 0.4));
    }
  }

  @override
  void paintStage(Canvas c) {
    if (slots.length > 2 && slots[2].isFilled) {
      sprite(c, 'snowman-face', _spots[2], (c) => Pen.face(c, const Offset(-4, -2), 30));
    }
  }

  @override
  void paintBackground(Canvas c) {
    c.drawRect(GameScene.worldRect, Pen.fillPaint(Ink.tint(Ink.sky, 0.3)));
    Paper.gridOverlay(c, GameScene.worldRect, alpha: 0.25);
    c.save();
    c.translate(180, 660);
    Nature.hill(c, 560, 150, seed: 2);
    c.restore();
    final r = Random(3);
    for (var i = 0; i < 24; i++) {
      c.save();
      c.translate(r.nextDouble() * 360, r.nextDouble() * 500);
      Nature.snowflake(c, 5);
      c.restore();
    }
    Pen.text(c, tr.gameSnowman, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progSnowmen(rounds);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(c, 'snowman-icon', s.center(Offset.zero), (c) {
    Pen.shape(c, Pen.circle(const Offset(0, 8), 12), fill: Ink.white, solid: true);
    Pen.shape(c, Pen.circle(const Offset(0, -10), 9), fill: Ink.white, solid: true);
  }, scale: s.width / 44);
}

final buildSnowmanGame = GameDefinition(
  gameId: 'build_snowman',
  name: (l) => l.gameSnowmanName,
  objective: (l) => l.gameSnowmanGoal,
  instructions: (l) => l.gameSnowmanHowTo,
  interactionType: Interaction.drag,
  accent: Ink.sky,
  scoreConfig: const ScoreConfig(bonus: 10),
  assetManifest: const ['snowballs', 'top-hat', 'scarf', 'carrot'],
  create: SnowmanScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    Thumb.put(c, s, 0.5, 0.78, (c) => _part(c, 1), scale: 0.6);
    Thumb.put(c, s, 0.5, 0.45, (c) {
      _part(c, 2);
      Pen.face(c, const Offset(-4, -2), 30);
    }, scale: 0.7);
    Thumb.put(c, s, 0.5, 0.2, Things.topHat, scale: 0.6);
  },
);
