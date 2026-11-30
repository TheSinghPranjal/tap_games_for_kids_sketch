import 'common.dart';
import 'target_scene.dart';

const _tints = [Ink.blue, Ink.purple, Ink.pink, Ink.sky];

/// Snowflakes swirl down; tap them to catch them before they land.
class SnowflakeScene extends TargetScene {
  SnowflakeScene(super.cfg);

  int _snowman = 0;

  @override
  double get spawnEvery => 0.55;

  @override
  int get maxAlive => ctx.simple ? 5 : 7;

  @override
  Target spawnTarget() => Target(
    id: newId('flake'),
    kind: rng.nextInt(_tints.length),
    pos: Offset(rand(30, 330), -30),
    vel: Offset(0, rand(45, 75) * ctx.speed),
    sway: rand(20, 40),
    swaySpeed: rand(1, 2),
    spin: rand(-1, 1),
    radius: 28,
    golden: rng.nextDouble() < 0.08,
  );

  @override
  bool isGone(Target t) => super.isGone(t) || t.pos.dy > 560;

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(c, t, 'flake-${t.kind}-${t.golden}', (c) {
    c.drawCircle(Offset.zero, 26, Pen.fillPaint((t.golden ? Ink.gold : Ink.white).withValues(alpha: 0.7)));
    Nature.snowflake(c, 24, color: t.golden ? Ink.gold : Ink.shade(_tints[t.kind], 0.15));
  });

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.chirp);
    fx.burst(t.pos, colors: const [Ink.white, Ink.sky], size: 4);
    if (hits % 10 == 0) _snowman++;
  }

  @override
  void paintBackground(Canvas c) {
    c.drawRect(GameScene.worldRect, Pen.fillPaint(Ink.tint(Ink.sky, 0.35)));
    Paper.gridOverlay(c, GameScene.worldRect, alpha: 0.25);
    c.save();
    c.translate(180, 640);
    Nature.hill(c, 520, 120, seed: 3);
    c.restore();
    for (final x in [40.0, 320.0]) {
      c.save();
      c.translate(x, 560);
      Pen.shape(
        c,
        Pen.poly(const [Offset(0, -80), Offset(30, 0), Offset(-30, 0)]),
        fill: Ink.leaf,
        solid: true,
        seed: x.round(),
      );
      Pen.shape(
        c,
        Pen.poly(const [Offset(0, -80), Offset(14, -40), Offset(-14, -40)]),
        fill: Ink.white,
        solid: true,
        width: 1.4,
      );
      c.restore();
    }
  }

  @override
  void paint(Canvas c) {
    // A snowman grows as you catch flakes.
    if (_snowman > 0) {
      sprite(c, 'snowman-$_snowman', const Offset(180, 560), (c) {
        for (var i = 0; i < _snowman.clamp(1, 3); i++) {
          final r = 28.0 - i * 7;
          Pen.shape(c, Pen.circle(Offset(0, -i * 40.0), r), fill: Ink.white, solid: true, seed: i + 2);
        }
        if (_snowman >= 3) Pen.face(c, const Offset(0, -80), 22);
      });
    }
    super.paint(c);
  }

  @override
  String get progressText => tr.progSnowflakes(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(
    c,
    'flake-icon',
    s.center(Offset.zero),
    (c) => Nature.snowflake(c, 18, color: Ink.blue),
    scale: s.width / 44,
  );
}

final snowflakeDanceGame = GameDefinition(
  gameId: 'snowflake_dance',
  name: (l) => l.gameSnowflakeName,
  objective: (l) => l.gameSnowflakeGoal,
  instructions: (l) => l.gameSnowflakeHowTo,
  interactionType: Interaction.tap,
  accent: Ink.blue,
  assetManifest: const ['snowflake', 'snow-hill', 'pine', 'snowman'],
  create: SnowflakeScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    for (final (fx, fy, r) in [(0.22, 0.3, 18.0), (0.5, 0.55, 22.0), (0.8, 0.3, 16.0), (0.35, 0.78, 14.0)]) {
      Thumb.put(c, s, fx, fy, (c) => Nature.snowflake(c, r, color: Ink.blue));
    }
  },
);
