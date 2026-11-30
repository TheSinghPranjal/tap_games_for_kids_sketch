import 'common.dart';
import 'target_scene.dart';

const _kiteColors = [Ink.coral, Ink.blue, Ink.mint, Ink.purple, Ink.orange, Ink.pink];

/// Kites sail across the windy sky; tap one to make it loop and dance.
class KiteFestivalScene extends TargetScene {
  KiteFestivalScene(super.cfg);

  @override
  double get spawnEvery => 0.9;

  @override
  int get maxAlive => ctx.simple ? 3 : 5;

  @override
  bool keepAfterHit(Target t) => true;

  @override
  Target spawnTarget() {
    final fromLeft = rng.nextBool();
    return Target(
      id: newId('kite'),
      kind: rng.nextInt(_kiteColors.length),
      pos: Offset(fromLeft ? -60 : 420, rand(110, 420)),
      vel: Offset((fromLeft ? 1 : -1) * rand(55, 85) * ctx.speed, 0),
      radius: 34,
      golden: rng.nextDouble() < 0.1,
    );
  }

  @override
  void tick(double dt) {
    super.tick(dt);
    for (final t in targets) {
      // Bob on the wind; a tapped kite loops up and away.
      t.pos += Offset(0, wave(time, 2, t.phase) * 18 * dt + (t.hit ? -120 * dt : 0));
      if (t.hit) t.rotation += dt * 7;
    }
  }

  @override
  void drawTarget(Canvas c, Target t) =>
      drawSprite(c, t, 'kite-${t.kind}-${t.golden}', (c) => Things.kite(c, t.golden ? Ink.gold : _kiteColors[t.kind]));

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.whoosh);
    fx.burst(t.pos, colors: [t.golden ? Ink.gold : _kiteColors[t.kind], Ink.white]);
  }

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world);
    for (final (o, w) in [
      (const Offset(70, 90), 100.0),
      (const Offset(260, 200), 90.0),
      (const Offset(120, 330), 70.0),
    ]) {
      c.save();
      c.translate(o.dx, o.dy);
      Nature.cloud(c, w, seed: w.round());
      c.restore();
    }
    // Wind swirls.
    for (final o in const [Offset(240, 120), Offset(60, 250), Offset(300, 380)]) {
      Pen.stroke(
        c,
        Path()
          ..moveTo(o.dx - 30, o.dy)
          ..quadraticBezierTo(o.dx, o.dy - 14, o.dx + 30, o.dy)
          ..quadraticBezierTo(o.dx + 44, o.dy + 8, o.dx + 30, o.dy + 12),
        ink: Ink.white,
        width: 2.4,
      );
    }
    c.save();
    c.translate(180, 660);
    Nature.hill(c, 520, 160, color: Ink.tint(Ink.mint, 0.6), hatch: Ink.mint, seed: 2);
    c.restore();
  }

  @override
  String get progressText => tr.progKites(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'kite-icon', s.center(const Offset(0, -6)), (c) => Things.kite(c, Ink.coral), scale: s.width / 90);
}

final kiteFestivalGame = GameDefinition(
  gameId: 'kite_festival',
  name: (l) => l.gameKitesName,
  objective: (l) => l.gameKitesGoal,
  instructions: (l) => l.gameKitesHowTo,
  interactionType: Interaction.tap,
  accent: Ink.blue,
  assetManifest: const ['kite', 'cloud', 'hill'],
  create: KiteFestivalScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    Thumb.put(c, s, 0.3, 0.35, (c) => Things.kite(c, Ink.coral), scale: 0.65, rotation: -0.3);
    Thumb.put(c, s, 0.72, 0.3, (c) => Things.kite(c, Ink.blue), scale: 0.55, rotation: 0.3);
  },
);
