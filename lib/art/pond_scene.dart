import 'dart:math';

import 'package:flutter/material.dart' hide Ink;

import '../core/sketch/ink.dart';
import '../core/sketch/paper.dart';
import '../core/sketch/pen.dart';
import 'nature.dart';
import 'pond_palette.dart';

/// The whole sunny pond backdrop (shared with the splash screen), drawn once
/// per screen size. Positions are fractions of the screen, taken from the
/// reference illustration; art sizes scale with the width.
class PondScenePainter extends CustomPainter {
  PondScenePainter({this.sun = true});

  /// The home screen hangs its sun from the sign's rope instead.
  final bool sun;

  @override
  void paint(Canvas canvas, Size size) {
    SpriteCache.draw(
      canvas,
      'home-scene-$sun-${size.width.round()}x${size.height.round()}',
      (c) => _paint(c, size, sun: sun),
    );
  }

  static void _at(Canvas c, Offset o, void Function(Canvas c) draw, {double scale = 1, double rot = 0}) {
    c.save();
    c.translate(o.dx, o.dy);
    if (rot != 0) c.rotate(rot);
    if (scale != 1) c.scale(scale);
    draw(c);
    c.restore();
  }

  /// A crayon cloud: white with blue pencil shading.
  static void _cloud(Canvas c, double w, int seed) => Nature.cloud(c, w, hatch: PondColors.cloudShade, seed: seed);

  /// Round leafy tree; its trunk base is at the origin.
  static void _tree(Canvas c, {required bool mirror, int seed = 1}) {
    if (mirror) c.scale(-1, 1);
    final trunk = Path()
      ..moveTo(-8, 0)
      ..quadraticBezierTo(-5, -40, -6, -84)
      ..lineTo(6, -84)
      ..quadraticBezierTo(5, -40, 9, 0)
      ..close();
    Pen.shape(c, trunk, fill: PondColors.brown, solid: true, hatch: PondColors.brownShade, seed: seed);
    // Forked branches.
    for (final (a, b) in [
      (const Offset(-2, -44), const Offset(-22, -70)),
      (const Offset(2, -54), const Offset(20, -76)),
    ]) {
      Pen.line(c, a, b, width: 6.5, seed: seed);
      Pen.line(c, a, b, ink: PondColors.brown, width: 3.5, seed: seed);
    }
    for (final (o, r) in [
      (const Offset(-26, -92), 24.0),
      (const Offset(26, -96), 24.0),
      (const Offset(-10, -116), 28.0),
      (const Offset(18, -122), 24.0),
      (const Offset(0, -94), 26.0),
    ]) {
      Pen.shape(
        c,
        Pen.circle(o, r),
        fill: PondColors.treeGreen,
        solid: true,
        hatch: PondColors.treeShade,
        hatchGap: 4,
        seed: seed + r.round() + o.dx.round(),
      );
    }
  }

  /// Wooden fence post with a pointed top; its base is at the origin.
  static Path _post(double w, double h) => Path()
    ..moveTo(-w / 2, 0)
    ..lineTo(-w / 2, -h + w / 2)
    ..lineTo(0, -h)
    ..lineTo(w / 2, -h + w / 2)
    ..lineTo(w / 2, 0)
    ..close();

  static void _paint(Canvas c, Size s, {required bool sun}) {
    final w = s.width, h = s.height;
    Offset at(double fx, double fy) => Offset(w * fx, h * fy);
    final k = w / 400; // art scale relative to a ~400pt wide phone

    // Sky: plain notebook graph paper.
    Paper.graph(c, Offset.zero & s, base: Ink.white, line: PondColors.gridLine, cell: 22, speckles: false);
    _at(c, at(0.155, 0.11), (c) => _cloud(c, 84, 3), scale: k);
    _at(c, at(0.49, 0.125), (c) => _cloud(c, 112, 5), scale: k);
    _at(c, at(0.97, 0.285), (c) => _cloud(c, 86, 7), scale: k);
    if (sun) _at(c, at(0.785, 0.115), (c) => happySun(c, 30), scale: k);

    // Trees on both sides, standing on the far meadow.
    final horizon = h * 0.455;
    _at(c, Offset(w * 0.085, horizon + 4), (c) => _tree(c, mirror: false, seed: 3), scale: k * 1.05);
    _at(c, Offset(w * 0.905, horizon + 4), (c) => _tree(c, mirror: true, seed: 9), scale: k * 0.95);

    // A row of bushes along the horizon.
    for (final (fx, rx, ry) in [
      (0.2, 48.0, 56.0),
      (0.44, 52.0, 62.0),
      (0.68, 52.0, 58.0),
      (0.88, 44.0, 50.0),
      (0.32, 46.0, 46.0),
      (0.56, 48.0, 50.0),
      (0.78, 44.0, 44.0),
    ]) {
      final o = Offset(w * fx, horizon + 4);
      final bush = Path.combine(
        PathOperation.intersect,
        Pen.oval(o, rx * k, ry * k),
        Path()..addRect(Rect.fromLTRB(o.dx - rx * k - 4, o.dy - ry * k - 4, o.dx + rx * k + 4, o.dy)),
      );
      Pen.shape(
        c,
        bush,
        fill: PondColors.bushGreen,
        solid: true,
        hatch: PondColors.bushShade,
        hatchGap: 4.5,
        seed: (fx * 100).round(),
      );
    }

    // Meadow from the horizon down.
    final meadow = Path()..moveTo(-10, horizon + 2);
    for (var x = -10.0; x < w + 10; x += w / 3) {
      meadow.quadraticBezierTo(x + w / 6, horizon - 6, x + w / 3, horizon + 2);
    }
    meadow
      ..lineTo(w + 10, h + 10)
      ..lineTo(-10, h + 10)
      ..close();
    Pen.shape(
      c,
      meadow,
      fill: PondColors.grass,
      solid: true,
      hatch: PondColors.grassShade,
      hatchAngle: -0.9,
      hatchGap: 4,
      seed: 12,
    );

    // Fences on both sides.
    for (final (x0, x1) in [(0.02, 0.28), (0.7, 0.98)]) {
      final base = h * 0.472;
      final ph = 34 * k;
      for (final dy in [0.32, 0.7]) {
        final y = base - ph * dy;
        Pen.shape(
          c,
          Pen.rrect(Rect.fromLTRB(w * x0 - 4, y - 3 * k, w * x1 + 4, y + 3 * k), 2),
          fill: PondColors.wood,
          solid: true,
          width: 1.8,
          seed: (dy * 10).round(),
          doubleLine: false,
        );
      }
      const posts = 6;
      for (var i = 0; i <= posts; i++) {
        final x = w * (x0 + (x1 - x0) * i / posts);
        _at(
          c,
          Offset(x, base),
          (c) => Pen.shape(
            c,
            _post(9, 34),
            fill: PondColors.wood,
            solid: true,
            hatch: PondColors.woodShade,
            seed: i + 1,
            width: 1.8,
            doubleLine: false,
          ),
          scale: k,
        );
      }
    }

    // The pond.
    final pond = Path()
      ..moveTo(-20, h * 0.505)
      ..cubicTo(w * 0.25, h * 0.48, w * 0.75, h * 0.48, w + 20, h * 0.51)
      ..lineTo(w + 20, h * 0.83)
      ..cubicTo(w * 0.78, h * 0.86, w * 0.6, h * 0.885, w * 0.4, h * 0.885)
      ..cubicTo(w * 0.2, h * 0.885, w * 0.05, h * 0.86, -20, h * 0.84)
      ..close();
    Pen.shape(
      c,
      pond,
      fill: PondColors.water,
      solid: true,
      hatch: PondColors.waterShade,
      hatchAngle: 0.6,
      hatchGap: 3.6,
      seed: 4,
      width: 2.6,
    );
    final ripples = Pen.inkPaint(Ink.white.withValues(alpha: 0.85), 1.8);
    final rnd = Random(5);
    c.save();
    c.clipPath(pond);
    for (var i = 0; i < 34; i++) {
      final o = Offset(rnd.nextDouble() * w, h * (0.5 + rnd.nextDouble() * 0.37));
      final rw = (10 + rnd.nextDouble() * 14) * k;
      c.drawPath(
        Path()
          ..moveTo(o.dx - rw / 2, o.dy)
          ..quadraticBezierTo(o.dx - rw / 4, o.dy - 2.5, o.dx, o.dy)
          ..quadraticBezierTo(o.dx + rw / 4, o.dy + 2.5, o.dx + rw / 2, o.dy),
        ripples,
      );
    }
    c.restore();

    // Rocks on the far bank.
    for (final (fx, fy, rw) in [(0.1, 0.515, 50.0), (0.19, 0.507, 34.0), (0.8, 0.51, 42.0), (0.9, 0.527, 46.0)]) {
      _at(
        c,
        at(fx, fy),
        (c) => Nature.rock(c, rw, seed: rw.round(), color: PondColors.rockGrey),
        scale: k,
      );
    }
    for (final (fx, fy) in [(0.45, 0.47), (0.93, 0.493)]) {
      _at(
        c,
        at(fx, fy),
        (c) => Nature.grass(c, 20, seed: (fx * 100).round(), color: PondColors.leafInk),
        scale: k,
      );
    }

    // Lily pads, most with a water lily.
    for (final (fx, fy, r, lily) in [
      (0.1, 0.61, 22.0, true),
      (0.885, 0.64, 25.0, true),
      (0.37, 0.835, 36.0, true),
      (0.73, 0.82, 26.0, false),
    ]) {
      _at(c, at(fx, fy), (c) {
        _lilyPad(c, r, seed: (fx * 100).round());
        if (lily) _waterLily(c, r * 0.8, seed: (fx * 100).round());
      }, scale: k);
    }

    // Front bank.
    final front = Path()
      ..moveTo(-10, h * 0.8)
      ..cubicTo(w * 0.1, h * 0.84, w * 0.15, h * 0.875, w * 0.35, h * 0.885)
      ..cubicTo(w * 0.55, h * 0.895, w * 0.72, h * 0.875, w * 0.82, h * 0.85)
      ..cubicTo(w * 0.9, h * 0.83, w * 0.95, h * 0.8, w + 10, h * 0.79)
      ..lineTo(w + 10, h + 10)
      ..lineTo(-10, h + 10)
      ..close();
    Pen.shape(
      c,
      front,
      fill: PondColors.grass,
      solid: true,
      hatch: PondColors.grassShade,
      hatchAngle: -0.9,
      hatchGap: 4,
      seed: 14,
    );
    for (final (fx, fy, rw) in [(0.21, 0.9, 54.0), (0.32, 0.94, 40.0)]) {
      _at(
        c,
        at(fx, fy),
        (c) => Nature.rock(c, rw, seed: rw.round() + 1, color: PondColors.rockGrey),
        scale: k,
      );
    }
    for (final (fx, fy) in [(0.25, 0.975), (0.47, 0.955), (0.68, 0.92), (0.83, 0.975), (0.55, 0.99)]) {
      _at(
        c,
        at(fx, fy),
        (c) => Nature.grass(c, 22, seed: (fx * 100).round(), color: PondColors.leafInk),
        scale: k,
      );
    }
    for (final (fx, fy) in [(0.115, 0.945), (0.6, 0.965), (0.89, 0.925)]) {
      _at(c, at(fx, fy), (c) => Nature.flower(c, Ink.white, r: 12, face: false, seed: (fx * 100).round()), scale: k);
    }

    // Cattails with long grass blades in the front corners.
    for (final (fx, mirror) in [(0.09, false), (0.9, true)]) {
      _at(c, at(fx, 0.895), (c) {
        if (mirror) c.scale(-1, 1);
        for (final (x, rh) in [(-10.0, 120.0), (12.0, 100.0)]) {
          c.save();
          c.translate(x, 0);
          _cattail(c, rh, seed: rh.round());
          c.restore();
        }
        for (final (ang, len) in [(-1.95, 70.0), (-1.75, 86.0), (-1.4, 78.0), (-1.15, 62.0), (-2.2, 54.0)]) {
          c.save();
          c.rotate(ang);
          Pen.shape(
            c,
            Nature.leafPath(len, 7),
            fill: PondColors.leafGreen,
            solid: true,
            hatch: PondColors.leafShade,
            seed: len.round(),
            width: 1.8,
            doubleLine: false,
          );
          c.restore();
        }
      }, scale: k);
    }
  }

  @override
  bool shouldRepaint(covariant PondScenePainter oldDelegate) => oldDelegate.sun != sun;
}

/// A beaming yellow sun with orange rays and a big open smile.
void happySun(Canvas c, double r) {
  for (var i = 0; i < 12; i++) {
    final a = i * pi / 6 + 0.12;
    final d = Offset(cos(a), sin(a));
    Pen.line(
      c,
      d * (r * 1.3),
      d * (r * (i.isEven ? 1.7 : 1.55)),
      ink: i.isEven ? PondColors.rayGold : PondColors.dash,
      width: 3,
    );
  }
  Pen.shape(
    c,
    Pen.circle(Offset.zero, r),
    fill: PondColors.sun,
    solid: true,
    hatch: PondColors.sunShade,
    hatchGap: 4,
    ink: PondColors.dash,
    width: 2.4,
    seed: 4,
  );
  // Eyes with a sparkle, rosy cheeks, open smile.
  for (final dx in [-r * 0.32, r * 0.32]) {
    c.drawOval(
      Rect.fromCenter(center: Offset(dx, -r * 0.18), width: r * 0.17, height: r * 0.24),
      Pen.fillPaint(Ink.navy),
    );
    Pen.dot(c, Offset(dx - r * 0.03, -r * 0.24), r * 0.035, Ink.white);
    c.drawOval(
      Rect.fromCenter(center: Offset(dx * 1.6, r * 0.18), width: r * 0.3, height: r * 0.17),
      Pen.fillPaint(PondColors.coral.withValues(alpha: 0.6)),
    );
  }
  final mouth = Path()
    ..moveTo(-r * 0.36, r * 0.12)
    ..quadraticBezierTo(0, r * 0.22, r * 0.36, r * 0.12)
    ..quadraticBezierTo(r * 0.3, r * 0.58, 0, r * 0.58)
    ..quadraticBezierTo(-r * 0.3, r * 0.58, -r * 0.36, r * 0.12)
    ..close();
  c.drawPath(mouth, Pen.fillPaint(Ink.shade(PondColors.coral, 0.1)));
  c.save();
  c.clipPath(mouth);
  c.drawCircle(Offset(0, r * 0.62), r * 0.2, Pen.fillPaint(PondColors.pink));
  c.restore();
  c.drawPath(mouth, Pen.inkPaint(Ink.navy, 2));
}

/// A pink water lily: pointed petals fanned upwards around a yellow heart.
void _waterLily(Canvas c, double r, {int seed = 1}) {
  c.save();
  c.translate(-r * 0.3, -r * 0.15);
  // Back row then front row, so the front petals overlap.
  for (final (angles, len, color) in [
    (const [-2.5, -1.95, -1.57, -1.19, -0.64], r * 1.35, PondColors.lilyLight),
    (const [-2.2, -1.57, -0.94], r * 1.05, PondColors.lily),
  ]) {
    for (final (i, a) in angles.indexed) {
      c.save();
      c.rotate(a);
      Pen.shape(
        c,
        Nature.leafPath(len, len * 0.42),
        fill: color,
        solid: true,
        hatch: PondColors.lilyShade,
        width: 1.7,
        seed: seed + i,
        doubleLine: false,
      );
      c.restore();
    }
  }
  Pen.shape(
    c,
    Pen.oval(const Offset(0, -2), r * 0.3, r * 0.2),
    fill: PondColors.yellow,
    solid: true,
    width: 1.4,
    seed: seed,
  );
  c.restore();
}

/// A bright lily pad with a notch.
void _lilyPad(Canvas c, double r, {int seed = 1}) {
  final p = Path.combine(
    PathOperation.difference,
    Pen.oval(Offset.zero, r, r * 0.62),
    Path()
      ..moveTo(0, 0)
      ..lineTo(r * 1.2, -r * 0.25)
      ..lineTo(r * 1.2, r * 0.15)
      ..close(),
  );
  Pen.shape(
    c,
    p,
    fill: PondColors.padGreen,
    solid: true,
    hatch: PondColors.padShade,
    hatchGap: 4,
    seed: seed,
    width: 2,
  );
}

/// A cattail: a curved green stem with a fat brown head.
void _cattail(Canvas c, double h, {int seed = 1}) {
  Pen.stroke(
    c,
    Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(-3, -h * 0.6, 2, -h),
    width: 5,
    seed: seed,
  );
  Pen.stroke(
    c,
    Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(-3, -h * 0.6, 2, -h),
    ink: PondColors.leafGreen,
    width: 2.6,
    seed: seed,
  );
  Pen.shape(
    c,
    Pen.rrect(Rect.fromCenter(center: Offset(2, -h + 14), width: 13, height: 32), 6.5),
    fill: PondColors.cattailBrown,
    solid: true,
    hatch: PondColors.cattailShade,
    hatchGap: 3.5,
    seed: seed,
    width: 2,
  );
  Pen.line(c, Offset(2, -h - 2), Offset(2, -h - 10), width: 1.8);
}
