import 'dart:math' as math;

import 'common.dart';
import 'target_scene.dart';

/// Sheep trot towards the fence; tap each one to help it hop over.
class SheepHopScene extends TargetScene {
  SheepHopScene(super.cfg);

  static const _fenceX = 180.0;

  @override
  int get maxAlive => ctx.simple ? 2 : 3;

  @override
  int get startCount => 1;

  @override
  double get spawnEvery => 1.6;

  @override
  bool keepAfterHit(Target t) => true;

  @override
  Target spawnTarget() => Target(
    id: newId('sheep'),
    kind: 0,
    pos: Offset(-50, 430 + rand(-10, 30)),
    vel: Offset(rand(55, 75) * ctx.speed, 0),
    radius: 40,
    golden: rng.nextDouble() < 0.1,
  );

  /// Height of the hop, 0..1, over 0.9 s after a tap.
  double _hop(Target t) => t.hit ? math.sin((t.hitAge / 0.9).clamp(0, 1) * math.pi) : 0;

  @override
  void tick(double dt) {
    super.tick(dt);
    // Un-tapped sheep wait at the fence, each queueing behind the one ahead.
    var limit = _fenceX - 70;
    final waiting = targets.where((t) => !t.hit).toList()..sort((a, b) => b.pos.dx.compareTo(a.pos.dx));
    for (final t in waiting) {
      if (t.pos.dx > limit) t.pos = Offset(limit, t.pos.dy);
      limit = t.pos.dx - 78;
    }
    for (final t in targets.where((t) => t.hit)) {
      t.vel = Offset(math.max(t.vel.dx, 120), 0);
    }
  }

  @override
  void drawTarget(Canvas c, Target t) {
    final y = t.pos.dy - _hop(t) * 120;
    sprite(
      c,
      'sheep-${t.golden}-${(t.age * 6).floor() % 4}',
      Offset(t.pos.dx, y),
      (c) {
        if (t.golden) c.drawCircle(Offset.zero, 34, Pen.fillPaint(Ink.yellow.withValues(alpha: 0.4)));
        Farm.sheep(c, legs: t.hit ? 0 : (t.age * 6).floor() % 4 * 0.8);
      },
      scale: hitScale(t) * 1.3,
      rotation: t.hit ? -0.25 * _hop(t) : 0,
    );
  }

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.whoosh);
    fx.burst(t.pos + const Offset(0, 20), colors: const [Ink.white, Ink.mint], count: 6);
  }

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world);
    c.save();
    c.translate(300, 90);
    Nature.moon(c, 30);
    c.restore();
    groundBand(c, const Rect.fromLTWH(0, 430, 360, 190), Ink.tint(Ink.mint, 0.55), seed: 3);
    for (final x in [40.0, 320.0]) {
      c.save();
      c.translate(x, 520);
      Nature.bush(c, 70);
      c.restore();
    }
  }

  @override
  void paint(Canvas c) {
    sprite(c, 'sheep-fence', const Offset(_fenceX, 470), (c) => Things.fence(c, w: 60));
    super.paint(c);
  }

  @override
  String get progressText => tr.progHops(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'sheep-icon', s.center(Offset.zero), Farm.sheep, scale: s.width / 64);
}

final sheepHopGame = GameDefinition(
  gameId: 'sheep_hop',
  name: (l) => l.gameSheepName,
  objective: (l) => l.gameSheepGoal,
  instructions: (l) => l.gameSheepHowTo,
  interactionType: Interaction.tap,
  accent: Ink.mint,
  assetManifest: const ['sheep', 'fence', 'moon'],
  create: SheepHopScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(c, s, 0.55, 0.92, (c) => Things.fence(c, w: 40), scale: 0.9);
    Thumb.put(c, s, 0.45, 0.4, Farm.sheep, scale: 1.1, rotation: -0.2);
  },
);
