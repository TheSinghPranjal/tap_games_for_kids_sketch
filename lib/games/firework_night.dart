import 'dart:math' as math;

import 'common.dart';
import 'target_scene.dart';

const _colors = [Ink.coral, Ink.yellow, Ink.blue, Ink.mint, Ink.purple, Ink.pink];

/// Little rockets climb into the night sky; tap one to burst it into a firework.
class FireworkScene extends TargetScene {
  FireworkScene(super.cfg);

  /// Bursts still blooming in the sky: (centre, colour, age).
  final _bursts = <(Offset, Color, double)>[];

  @override
  double get spawnEvery => 0.8;

  @override
  Target spawnTarget() => Target(
    id: newId('rocket'),
    kind: rng.nextInt(_colors.length),
    pos: Offset(rand(40, 320), 600),
    vel: Offset(rand(-12, 12), -rand(80, 120) * ctx.speed),
    gravity: 12,
    golden: rng.nextDouble() < 0.1,
  );

  @override
  void tick(double dt) {
    super.tick(dt);
    for (var i = _bursts.length - 1; i >= 0; i--) {
      final (o, col, age) = _bursts[i];
      age + dt > 1.4 ? _bursts.removeAt(i) : _bursts[i] = (o, col, age + dt);
    }
  }

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(
    c,
    t,
    'rocket-${t.kind}-${t.golden}',
    (c) => Things.skyRocket(c, t.golden ? Ink.gold : _colors[t.kind]),
  );

  @override
  void onHit(Target t) {
    final color = t.golden ? Ink.gold : _colors[t.kind];
    _bursts.add((t.pos, color, 0));
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.pop);
    fx.burst(t.pos, colors: [color, Ink.white], count: 12, speed: 140);
    if (t.golden) fx.confetti(t.pos);
  }

  @override
  void paintBackground(Canvas c) {
    c.drawRect(GameScene.worldRect, Pen.fillPaint(Ink.night));
    Paper.gridOverlay(c, GameScene.worldRect, alpha: 0.12);
    final r = Random(4);
    for (var i = 0; i < 40; i++) {
      Pen.twinkle(
        c,
        Offset(r.nextDouble() * 360, r.nextDouble() * 420),
        2 + r.nextDouble() * 2,
        Ink.white.withValues(alpha: 0.7),
      );
    }
    c.save();
    c.translate(300, 70);
    Nature.moon(c, 26);
    c.restore();
    // Rooftops.
    for (var i = 0; i < 5; i++) {
      final x = i * 80.0 - 10, h = 70.0 + (i * 37) % 50;
      Pen.shape(
        c,
        Pen.poly([
          Offset(x, 620),
          Offset(x, 620 - h),
          Offset(x + 40, 580 - h),
          Offset(x + 80, 620 - h),
          Offset(x + 80, 620),
        ]),
        fill: Ink.tint(Ink.night, 0.25),
        solid: true,
        ink: Ink.sky,
        seed: i + 2,
      );
      Pen.dot(c, Offset(x + 40, 640 - h), 7, Ink.yellow);
    }
  }

  @override
  void paint(Canvas c) {
    for (final (o, col, age) in _bursts) {
      final k = Flight.ease((age / 0.6).clamp(0, 1));
      final fade = (1 - (age - 0.6) / 0.8).clamp(0.0, 1.0);
      final paint = Pen.inkPaint(col.withValues(alpha: fade), 3);
      for (var i = 0; i < 12; i++) {
        final d = Offset(math.cos(i * math.pi / 6), math.sin(i * math.pi / 6));
        c.drawLine(o + d * (14 * k), o + d * (54 * k), paint);
        Pen.dot(c, o + d * (60 * k), 3, col.withValues(alpha: fade));
      }
    }
    super.paint(c);
  }

  @override
  String get progressText => tr.progFireworks(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'rocket-icon', s.center(Offset.zero), (c) => Things.skyRocket(c, Ink.coral), scale: s.width / 70);
}

final fireworkNightGame = GameDefinition(
  gameId: 'firework_night',
  name: (l) => l.gameFireworksName,
  objective: (l) => l.gameFireworksGoal,
  instructions: (l) => l.gameFireworksHowTo,
  interactionType: Interaction.tap,
  accent: Ink.purple,
  assetManifest: const ['sky-rocket', 'moon', 'rooftops'],
  create: FireworkScene.new,
  thumbnail: (c, s) {
    Thumb.scene(c, s, Ink.night);
    Thumb.put(c, s, 0.3, 0.4, (c) {
      for (var i = 0; i < 10; i++) {
        final d = Offset(math.cos(i * math.pi / 5), math.sin(i * math.pi / 5));
        Pen.line(c, d * 10, d * 34, ink: Ink.yellow, width: 3);
      }
    });
    Thumb.put(c, s, 0.72, 0.36, (c) {
      for (var i = 0; i < 10; i++) {
        final d = Offset(math.cos(i * math.pi / 5), math.sin(i * math.pi / 5));
        Pen.line(c, d * 8, d * 26, ink: Ink.pink, width: 3);
      }
    });
    Thumb.put(c, s, 0.55, 0.75, (c) => Things.skyRocket(c, Ink.blue));
  },
);
