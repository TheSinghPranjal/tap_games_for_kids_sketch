import 'common.dart';
import 'target_scene.dart';

const _spots = [
  Offset(110, 150),
  Offset(180, 120),
  Offset(250, 150),
  Offset(90, 220),
  Offset(150, 200),
  Offset(215, 205),
  Offset(275, 225),
  Offset(130, 270),
  Offset(235, 270),
  Offset(180, 250),
];

/// Ripe apples grow on the tree; tap one and it drops into the basket.
class AppleOrchardScene extends TargetScene {
  AppleOrchardScene(super.cfg);

  static const _basket = Offset(180, 530);
  double _basketBounce = 1;

  @override
  int get maxAlive => ctx.simple ? 5 : 7;

  @override
  int get startCount => 5;

  @override
  Target spawnTarget() {
    final taken = targets.map((t) => t.kind).toSet();
    final free = [
      for (var i = 0; i < _spots.length; i++)
        if (!taken.contains(i)) i,
    ];
    final spot = free.isEmpty ? rng.nextInt(_spots.length) : pick(free);
    return Target(
      id: newId('apple'),
      kind: spot,
      pos: _spots[spot],
      life: rand(5, 8) * ctx.patience,
      radius: 26,
      golden: rng.nextDouble() < 0.1,
    );
  }

  @override
  void tick(double dt) {
    super.tick(dt);
    _basketBounce = (_basketBounce + dt * 3).clamp(0, 1);
  }

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(
    c,
    t,
    'orchard-apple-${t.golden}',
    (c) => t.golden ? Props.gem(c, 18, color: Ink.gold) : Props.apple(c),
  );

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.collect);
    final golden = t.golden;
    fly(
      t.pos,
      _basket + const Offset(0, -18),
      0.6,
      (c, p, k) =>
          sprite(c, 'orchard-apple-$golden', p, (c) => golden ? Props.gem(c, 18, color: Ink.gold) : Props.apple(c)),
      arc: -40,
      onArrive: () {
        _basketBounce = 0;
        fx.burst(_basket + const Offset(0, -20), colors: const [Ink.coral, Ink.yellow], count: 6);
      },
    );
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    groundBand(c, const Rect.fromLTWH(0, 440, 360, 180), Ink.tint(Ink.mint, 0.55), seed: 3);
    c.save();
    c.translate(180, 230);
    Things.appleTree(c);
    c.restore();
    c.save();
    c.translate(300, 70);
    Nature.sun(c, 28);
    c.restore();
  }

  @override
  void paint(Canvas c) {
    super.paint(c);
    final (sx, sy) = squash(_basketBounce, 0.12);
    sprite(c, 'orchard-basket', _basket, (c) => Props.basket(c, w: 110, h: 60), sx: sx, sy: sy);
  }

  @override
  String get progressText => tr.progApples(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'orchard-icon', s.center(Offset.zero), Props.apple, scale: s.width / 50);
}

final appleOrchardGame = GameDefinition(
  gameId: 'apple_orchard',
  name: (l) => l.gameOrchardName,
  objective: (l) => l.gameOrchardGoal,
  instructions: (l) => l.gameOrchardHowTo,
  interactionType: Interaction.tap,
  accent: Ink.coral,
  assetManifest: const ['apple', 'apple-tree', 'basket'],
  create: AppleOrchardScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(c, s, 0.5, 0.55, Things.appleTree, scale: 0.36);
    for (final (fx, fy) in [(0.38, 0.35), (0.6, 0.3), (0.5, 0.55), (0.68, 0.55)]) {
      Thumb.put(c, s, fx, fy, Props.apple, scale: 0.7);
    }
  },
);
