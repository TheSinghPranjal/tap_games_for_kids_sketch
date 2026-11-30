import 'dart:math' as math;

import 'common.dart';
import 'target_scene.dart';

const _holes = [Offset(80, 300), Offset(280, 300), Offset(180, 400), Offset(70, 500), Offset(290, 500)];

/// Bunnies peek out of their burrows; tap one to say hello before it hides.
class PeekabooScene extends TargetScene {
  PeekabooScene(super.cfg);

  @override
  int get maxAlive => ctx.simple ? 2 : 3;

  @override
  int get startCount => 1;

  @override
  double get spawnEvery => 0.9;

  @override
  bool keepAfterHit(Target t) => true;

  @override
  Target spawnTarget() {
    final busy = targets.map((t) => t.kind).toSet();
    final free = [
      for (var i = 0; i < _holes.length; i++)
        if (!busy.contains(i)) i,
    ];
    final hole = free.isEmpty ? rng.nextInt(_holes.length) : pick(free);
    return Target(
      id: newId('bunny'),
      kind: hole,
      pos: _holes[hole] + const Offset(0, -26),
      life: rand(1.8, 2.6) * ctx.patience,
      radius: 38,
      golden: rng.nextDouble() < 0.1,
    );
  }

  /// 0 hidden .. 1 fully out: up quickly, wait, then back down.
  double _rise(Target t) {
    final end = t.hit ? t.age - t.hitAge + 0.6 : t.life;
    final up = (t.age / 0.3).clamp(0.0, 1.0);
    final down = ((end - t.age) / 0.3).clamp(0.0, 1.0);
    return math.min(up, down);
  }

  @override
  bool canHit(Target t) => _rise(t) > 0.4;

  @override
  bool isGone(Target t) => t.age >= t.life || (t.hit && t.hitAge > 0.6);

  @override
  void drawTarget(Canvas c, Target t) {
    final hole = _holes[t.kind];
    final rise = Flight.ease(_rise(t));
    c.save();
    c.clipRect(Rect.fromLTRB(hole.dx - 60, hole.dy - 120, hole.dx + 60, hole.dy));
    sprite(
      c,
      'bunny-${t.golden}-${t.hit}',
      hole + Offset(0, 40 - 66 * rise),
      (c) => Farm.bunny(
        c,
        mood: t.hit ? Mood.wow : Mood.happy,
        fur: t.golden ? Ink.tint(Ink.gold, 0.5) : const Color(0xFFF4F0EA),
      ),
      scale: hitScale(t) * 1.1,
    );
    c.restore();
  }

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.chirp);
    fx.hearts(t.pos + const Offset(0, -30), color: t.golden ? Ink.gold : Ink.pink);
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    groundBand(c, const Rect.fromLTWH(0, 220, 360, 400), Ink.tint(Ink.mint, 0.5), seed: 2);
    for (final (o, w) in [(const Offset(80, 110), 100.0), (const Offset(270, 150), 80.0)]) {
      c.save();
      c.translate(o.dx, o.dy);
      Nature.cloud(c, w, seed: w.round());
      c.restore();
    }
    for (final h in _holes) {
      c.save();
      c.translate(h.dx, h.dy);
      Pen.shape(c, Pen.oval(Offset.zero, 50, 16), fill: const Color(0xFF6E4A2E), solid: true, seed: h.dx.round());
      c.restore();
      c.save();
      c.translate(h.dx - 50, h.dy + 18);
      Nature.grass(c, 30, seed: h.dy.round());
      c.restore();
    }
  }

  @override
  void paint(Canvas c) {
    super.paint(c);
    // Burrow rims in front of the bunnies.
    for (final h in _holes) {
      sprite(c, 'burrow-rim', h + const Offset(0, 6), (c) {
        Pen.stroke(
          c,
          Path()..addArc(Rect.fromCenter(center: Offset.zero, width: 104, height: 30), 0.15, math.pi - 0.3),
          ink: Ink.brown,
          width: 4,
        );
      });
    }
  }

  @override
  String get progressText => tr.progHellos(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'bunny-icon', s.center(const Offset(0, 6)), Farm.bunny, scale: s.width / 64);
}

final peekabooBunniesGame = GameDefinition(
  gameId: 'peekaboo_bunnies',
  name: (l) => l.gamePeekabooName,
  objective: (l) => l.gamePeekabooGoal,
  instructions: (l) => l.gamePeekabooHowTo,
  interactionType: Interaction.tap,
  accent: Ink.mint,
  assetManifest: const ['bunny', 'burrow', 'cloud'],
  create: PeekabooScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    for (final (fx, fy) in [(0.25, 0.75), (0.72, 0.6)]) {
      Thumb.put(
        c,
        s,
        fx,
        fy + 0.12,
        (c) => Pen.shape(c, Pen.oval(Offset.zero, 34, 10), fill: const Color(0xFF6E4A2E), solid: true),
      );
    }
    Thumb.put(c, s, 0.25, 0.62, Farm.bunny, scale: 0.8);
    Thumb.put(c, s, 0.72, 0.47, (c) => Farm.bunny(c, mood: Mood.wow), scale: 0.8);
  },
);
