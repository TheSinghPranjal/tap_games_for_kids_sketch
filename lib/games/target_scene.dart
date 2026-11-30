import 'package:flutter/foundation.dart' show visibleForTesting;

import 'common.dart';

/// One tappable thing in a [TargetScene].
class Target {
  Target({
    required this.id,
    required this.kind,
    required this.pos,
    this.vel = Offset.zero,
    this.gravity = 0,
    this.sway = 0,
    this.swaySpeed = 1.4,
    this.life = double.infinity,
    this.radius = 30,
    this.golden = false,
    this.spin = 0,
  }) : phase = pos.dx * 0.05;

  final String id;
  final int kind;
  Offset pos;
  Offset vel;
  final double gravity;

  /// Side-to-side drift in px/s, on a sine wave (snowflakes, leaves).
  final double sway, swaySpeed, phase;

  /// Seconds until it leaves by itself (peeking critters, ripe apples).
  final double life;
  final double radius;

  /// Special targets score [ScoreConfig.bonus] instead of the base points.
  final bool golden;
  final double spin;
  double age = 0;
  double rotation = 0;

  /// Set once tapped; scenes may keep a tapped target around to animate it.
  bool hit = false;
  double hitAge = 0;

  /// 0..1 grow-in over the first moments, so nothing pops in abruptly.
  double get appear => (age / 0.25).clamp(0.0, 1.0);

  /// 1 while alive, falling to 0 over the last half second of [life].
  double get fade => life.isInfinite ? 1 : ((life - age) / 0.5).clamp(0.0, 1.0);
}

/// Shared rules for "tap the things before they go" games: targets spawn,
/// move under simple physics, and a tap scores each one exactly once.
/// Each game only decides how targets spawn, look and react.
abstract class TargetScene extends GameScene {
  TargetScene(this.cfg);
  final ScoreConfig cfg;

  // ---- provided by each game ---------------------------------------------

  /// A new target; [newId] gives it a unique scoring key.
  Target spawnTarget();

  void drawTarget(Canvas c, Target t);

  /// Called once when a target is tapped: effects and sounds.
  void onHit(Target t);

  /// How many targets may be on screen at once.
  int get maxAlive => ctx.simple ? 4 : 6;

  /// Seconds between spawns (randomised by +-30%).
  double get spawnEvery => 0.7;

  /// How many to place when the round starts.
  int get startCount => 3;

  /// Tapped targets normally vanish; return true to keep animating one.
  bool keepAfterHit(Target t) => false;

  /// Out of the world (with a margin) or past its life.
  bool isGone(Target t) =>
      t.age >= t.life ||
      t.pos.dy < -90 ||
      t.pos.dy > GameScene.world.height + 90 ||
      t.pos.dx < -110 ||
      t.pos.dx > GameScene.world.width + 110;

  /// Override for things that may only be tapped part of the time
  /// (critters still hiding in their burrow).
  bool canHit(Target t) => true;

  // ---- state ----------------------------------------------------------------

  final targets = <Target>[];
  int hits = 0;
  double _spawnIn = 0;

  @visibleForTesting
  List<Target> get debugTargets => List.unmodifiable(targets);

  @override
  void setup() {
    for (var i = 0; i < startCount; i++) {
      final t = spawnTarget()..age = 0.25 + i * 0.1;
      targets.add(t);
    }
  }

  @override
  void tick(double dt) {
    for (final t in targets) {
      t
        ..age += dt
        ..vel += Offset(0, t.gravity * dt)
        ..pos += (t.vel + Offset(wave(time, t.swaySpeed, t.phase) * t.sway, 0)) * dt
        ..rotation += t.spin * dt;
      if (t.hit) t.hitAge += dt;
    }
    targets.removeWhere((t) => isGone(t) || (t.hit && !keepAfterHit(t)));
    if (ended) return;
    _spawnIn -= dt;
    if (_spawnIn <= 0 && targets.where((t) => !t.hit).length < maxAlive) {
      targets.add(spawnTarget());
      _spawnIn = spawnEvery * rand(0.7, 1.3) / (ctx.simple ? 0.8 : 1);
    }
  }

  @override
  void onTap(Offset p) {
    if (ended) return;
    for (final t in targets.reversed) {
      if (t.hit || !canHit(t) || (t.pos - p).distance > t.radius * hitScale(t) + ctx.hitPad) continue;
      t.hit = true;
      hits++;
      score(t.golden ? cfg.bonus : cfg.base, t.id, t.pos);
      onHit(t);
      return;
    }
  }

  /// Size multiplier for drawing and hit-testing (bigger in little-kid mode).
  double hitScale(Target t) => ctx.simple ? 1.2 : 1.0;

  @override
  void paint(Canvas c) {
    for (final t in targets) {
      drawTarget(c, t);
    }
  }

  /// Draws a cached sprite for [t] with grow-in and fade-out applied.
  void drawSprite(Canvas c, Target t, String key, void Function(Canvas c) build, {double scale = 1}) => sprite(
    c,
    key,
    t.pos,
    build,
    scale: scale * hitScale(t) * Flight.ease(t.appear),
    rotation: t.rotation,
    opacity: t.fade,
  );
}
