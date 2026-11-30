import 'common.dart';
import 'target_scene.dart';

/// Popcorn jumps out of the pot; tap each piece while it flies.
class PopcornScene extends TargetScene {
  PopcornScene(super.cfg);

  static const _pot = Offset(180, 520);
  double _shake = 1;

  @override
  double get spawnEvery => 0.6;

  @override
  int get startCount => 1;

  @override
  Target spawnTarget() {
    _shake = 0;
    return Target(
      id: newId('popcorn'),
      kind: rng.nextInt(4),
      pos: _pot + Offset(rand(-50, 50), -40),
      vel: Offset(rand(-70, 70), -rand(430, 520)) * (ctx.simple ? 0.85 : 1),
      gravity: 340 * (ctx.simple ? 0.7 : 1),
      spin: rand(-3, 3),
      radius: 26,
      golden: rng.nextDouble() < 0.1,
    );
  }

  @override
  bool isGone(Target t) => super.isGone(t) || (t.vel.dy > 0 && t.pos.dy > _pot.dy - 30);

  @override
  void tick(double dt) {
    super.tick(dt);
    _shake = (_shake + dt * 4).clamp(0, 1);
  }

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(c, t, 'popcorn-${t.kind}-${t.golden}', (c) {
    if (t.golden) c.drawCircle(Offset.zero, 20, Pen.fillPaint(Ink.yellow.withValues(alpha: 0.5)));
    Things.popcorn(c, seed: t.kind + 1);
  }, scale: 1.3);

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.pop);
    fx
      ..burst(t.pos, colors: const [Ink.yellow, Ink.cream], count: 6)
      ..ring(t.pos, color: Ink.gold);
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    // Cinema-stripe wall and a counter.
    for (var x = 0.0; x < 360; x += 40) {
      c.drawRect(Rect.fromLTWH(x, 0, 20, 470), Pen.fillPaint(Ink.tint(Ink.coral, 0.15)));
    }
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-10, 560, 380, 70), 4),
      fill: Ink.sand,
      solid: true,
      hatch: Ink.brown,
      seed: 2,
    );
  }

  @override
  void paint(Canvas c) {
    super.paint(c);
    final (sx, sy) = squash(_shake, 0.06);
    sprite(c, 'popcorn-pot', _pot, Things.pot, sx: sx, sy: sy);
  }

  @override
  String get progressText => tr.progPopcorn(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'popcorn-icon', s.center(Offset.zero), Things.popcorn, scale: s.width / 34);
}

final popcornPartyGame = GameDefinition(
  gameId: 'popcorn_party',
  name: (l) => l.gamePopcornName,
  objective: (l) => l.gamePopcornGoal,
  instructions: (l) => l.gamePopcornHowTo,
  interactionType: Interaction.tap,
  accent: Ink.yellow,
  assetManifest: const ['popcorn', 'pot'],
  create: PopcornScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.coral);
    Thumb.put(c, s, 0.5, 0.9, Things.pot, scale: 0.45);
    for (final (fx, fy, seed) in [(0.3, 0.35, 1), (0.52, 0.22, 2), (0.72, 0.4, 3)]) {
      Thumb.put(c, s, fx, fy, (c) => Things.popcorn(c, seed: seed), scale: 1.1);
    }
  },
);
