import 'common.dart';
import 'target_scene.dart';

const _leafColors = [Ink.orange, Ink.coral, Ink.yellow, Ink.brown, Color(0xFFD9573B)];

/// Autumn leaves drift down from the branches; tap to catch them.
class AutumnLeavesScene extends TargetScene {
  AutumnLeavesScene(super.cfg);

  int _pile = 0;

  @override
  double get spawnEvery => 0.6;

  @override
  Target spawnTarget() => Target(
    id: newId('leaf'),
    kind: rng.nextInt(_leafColors.length),
    pos: Offset(rand(30, 330), 70),
    vel: Offset(0, rand(40, 65) * ctx.speed),
    sway: rand(40, 70),
    swaySpeed: rand(1.2, 2),
    spin: rand(-1.5, 1.5),
    radius: 28,
    golden: rng.nextDouble() < 0.08,
  );

  @override
  bool isGone(Target t) => super.isGone(t) || t.pos.dy > 560;

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(c, t, 'fall-leaf-${t.kind}-${t.golden}', (c) {
    c.rotate(-0.8);
    // Leaves are drawn from the stem; centre this one on the target.
    c.translate(-29, 0);
    Nature.leaf(c, 58, color: t.golden ? Ink.gold : _leafColors[t.kind], width: 0.5, seed: t.kind + 2);
  });

  @override
  void onHit(Target t) {
    _pile++;
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.whoosh);
    fx.burst(t.pos, colors: [t.golden ? Ink.gold : _leafColors[t.kind], Ink.yellow], count: 6);
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    // A big branch along the top.
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-20, 20, 400, 30), 14),
      fill: Ink.brown,
      solid: true,
      hatch: Ink.shade(Ink.brown, 0.2),
      seed: 2,
    );
    for (var i = 0; i < 9; i++) {
      c.save();
      c.translate(20 + i * 40.0, 52);
      c.rotate(1.2 + (i % 3) * 0.3);
      Nature.leaf(c, 30, color: _leafColors[i % 5], seed: i);
      c.restore();
    }
    groundBand(c, const Rect.fromLTWH(0, 540, 360, 80), Ink.tint(Ink.orange), seed: 4);
  }

  @override
  void paint(Canvas c) {
    // The leaf pile grows with every catch.
    final h = (_pile * 1.6).clamp(0, 80).toDouble();
    if (h > 0) {
      sprite(c, 'leaf-pile-${h ~/ 8}', const Offset(180, 560), (c) {
        final k = h ~/ 8 * 8.0 + 8;
        Pen.shape(
          c,
          Path()
            ..addArc(Rect.fromCenter(center: Offset.zero, width: 140 + k, height: k * 2), 3.14159, 3.14159)
            ..close(),
          fill: Ink.orange,
          solid: true,
          hatch: Ink.coral,
          seed: 3,
        );
      });
    }
    super.paint(c);
  }

  @override
  String get progressText => tr.progLeaves(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(c, 'leaf-icon', s.center(Offset.zero), (c) {
    c.rotate(-0.8);
    Nature.leaf(c, 36, color: Ink.orange, width: 0.5);
  }, scale: s.width / 44);
}

final autumnLeavesGame = GameDefinition(
  gameId: 'autumn_leaves',
  name: (l) => l.gameLeavesName,
  objective: (l) => l.gameLeavesGoal,
  instructions: (l) => l.gameLeavesHowTo,
  interactionType: Interaction.tap,
  accent: Ink.orange,
  assetManifest: const ['leaf', 'branch', 'leaf-pile'],
  create: AutumnLeavesScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.orange);
    for (final (fx, fy, r, col) in [
      (0.25, 0.35, -0.4, Ink.orange),
      (0.55, 0.6, 0.6, Ink.coral),
      (0.8, 0.3, 1.4, Ink.yellow),
    ]) {
      Thumb.put(c, s, fx, fy, (c) => Nature.leaf(c, 40, color: col, width: 0.5), rotation: r);
    }
  },
);
