import 'common.dart';
import 'target_scene.dart';

const _duckColors = [Ink.yellow, Ink.pink, Ink.sky, Ink.mint, Ink.orange];

/// Rubber ducks bob down the stream; tap each one to hear it quack.
class DuckStreamScene extends TargetScene {
  DuckStreamScene(super.cfg);

  static const _lanes = [300.0, 400.0, 500.0];

  @override
  double get spawnEvery => 0.9;

  @override
  Target spawnTarget() {
    final lane = rng.nextInt(_lanes.length);
    final right = lane.isEven;
    return Target(
      id: newId('duck'),
      kind: rng.nextInt(_duckColors.length) * 2 + (right ? 0 : 1),
      pos: Offset(right ? -40 : 400, _lanes[lane]),
      vel: Offset((right ? 1 : -1) * rand(45, 70) * ctx.speed, 0),
      radius: 32,
      golden: rng.nextDouble() < 0.1,
    );
  }

  @override
  void drawTarget(Canvas c, Target t) {
    final bob = wave(time, 3, t.phase) * 4;
    final flip = t.kind.isOdd;
    sprite(
      c,
      'duck-${t.kind ~/ 2}-${t.golden}',
      t.pos + Offset(0, bob),
      (c) => Farm.duck(c, color: t.golden ? Ink.gold : _duckColors[t.kind ~/ 2]),
      scale: hitScale(t) * 1.3 * Flight.ease(t.appear),
      sx: flip ? -1 : 1,
      rotation: wave(time, 3, t.phase) * 0.08,
    );
  }

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.chirp);
    fx
      ..splash(t.pos + const Offset(0, 16))
      ..hearts(t.pos + const Offset(0, -24), count: 2);
  }

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world, wash: Ink.mint);
    waterBody(c, Pen.rrect(const Rect.fromLTWH(-20, 250, 400, 300), 40), seed: 3);
    for (final (x, y) in [(30.0, 240.0), (300.0, 236.0), (60.0, 560.0), (320.0, 566.0)]) {
      c.save();
      c.translate(x, y);
      Nature.reed(c, 60, seed: x.round());
      c.restore();
    }
    for (final (x, y) in [(90.0, 120.0), (250.0, 150.0)]) {
      c.save();
      c.translate(x, y);
      Nature.flower(c, Ink.bright[(x ~/ 10) % 7], r: 16);
      c.restore();
    }
  }

  @override
  String get progressText => tr.progQuacks(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'duck-icon', s.center(Offset.zero), Farm.duck, scale: s.width / 56);
}

final duckStreamGame = GameDefinition(
  gameId: 'duck_stream',
  name: (l) => l.gameDucksName,
  objective: (l) => l.gameDucksGoal,
  instructions: (l) => l.gameDucksHowTo,
  interactionType: Interaction.tap,
  accent: Ink.yellow,
  assetManifest: const ['rubber-duck', 'stream', 'reed'],
  create: DuckStreamScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    Thumb.put(c, s, 0.3, 0.55, Farm.duck, scale: 1.1);
    Thumb.put(c, s, 0.72, 0.45, (c) => Farm.duck(c, color: Ink.pink), scale: 0.9);
  },
);
