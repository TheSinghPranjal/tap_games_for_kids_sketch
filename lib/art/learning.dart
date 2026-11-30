import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../core/sketch/ink.dart';
import '../core/sketch/pen.dart';

/// The basic shapes taught in the learning games, by index.
enum ShapeKind { circle, square, triangle, star, heart, rectangle, oval, diamond }

/// Named crayon colours taught in the learning games, by index.
enum Crayon { red, yellow, blue, green, orange, purple, pink, brown }

extension CrayonColor on Crayon {
  Color get color => switch (this) {
    Crayon.red => const Color(0xFFE8574A),
    Crayon.yellow => Ink.yellow,
    Crayon.blue => Ink.blue,
    Crayon.green => Ink.mint,
    Crayon.orange => Ink.orange,
    Crayon.purple => Ink.purple,
    Crayon.pink => Ink.pink,
    Crayon.brown => Ink.brown,
  };
}

/// Feelings shown on the faces game, by index.
enum Feeling { happy, sad, surprised, sleepy, silly }

/// Shapes, faces, letter tiles and silhouettes, drawn around the origin.
class Learn {
  Learn._();

  static Path shapePath(ShapeKind k, double r) => switch (k) {
    ShapeKind.circle => Pen.circle(Offset.zero, r),
    ShapeKind.square => Pen.rrect(Rect.fromCenter(center: Offset.zero, width: r * 1.7, height: r * 1.7), 4),
    ShapeKind.triangle => Pen.poly([Offset(0, -r * 1.05), Offset(r * 1.05, r * 0.8), Offset(-r * 1.05, r * 0.8)]),
    ShapeKind.star => Pen.star(Offset.zero, r * 1.1, r * 0.48),
    ShapeKind.heart => Pen.heartPath(const Offset(0, -2), r * 0.95),
    ShapeKind.rectangle => Pen.rrect(Rect.fromCenter(center: Offset.zero, width: r * 2.1, height: r * 1.2), 4),
    ShapeKind.oval => Pen.oval(Offset.zero, r * 1.15, r * 0.75),
    ShapeKind.diamond => Pen.poly([Offset(0, -r * 1.1), Offset(r * 0.8, 0), Offset(0, r * 1.1), Offset(-r * 0.8, 0)]),
  };

  static void shape(Canvas c, ShapeKind k, Color color, {double r = 30, bool face = false}) {
    Pen.shape(c, shapePath(k, r), fill: color, solid: true, hatch: Ink.shade(color, 0.18), seed: k.index + 2);
    if (face) Pen.face(c, Offset(0, k == ShapeKind.triangle ? r * 0.25 : 0), r * 0.8);
  }

  /// A dashed-feeling outline of a shape, used for "put it here" holes.
  static void shapeHole(Canvas c, ShapeKind k, {double r = 30}) {
    Pen.shape(c, shapePath(k, r), fill: Ink.white.withValues(alpha: 0.6), width: 1.8, doubleLine: false);
  }

  /// A round crayon-coloured paint splat.
  static void splat(Canvas c, Color color, {int seed = 1}) {
    final r = math.Random(seed);
    const n = 10;
    final pts = [
      for (var i = 0; i < n; i++)
        Offset.fromDirection(i / n * math.pi * 2, (i.isEven ? 31.0 : 25.0) + r.nextDouble() * 4),
    ];
    // Smooth blob: curve through the midpoints, bulging towards each point.
    final start = (pts.last + pts.first) / 2;
    final p = Path()..moveTo(start.dx, start.dy);
    for (var i = 0; i < n; i++) {
      final mid = (pts[i] + pts[(i + 1) % n]) / 2;
      p.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
    }
    p.close();
    Pen.shape(c, p, fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: seed);
    Pen.twinkle(c, const Offset(-10, -10), 5, Ink.white);
  }

  /// A round face showing a feeling.
  static void feeling(Canvas c, Feeling f) {
    final skin = switch (f) {
      Feeling.happy => Ink.yellow,
      Feeling.sad => Ink.sky,
      Feeling.surprised => Ink.orange,
      Feeling.sleepy => Ink.purple,
      Feeling.silly => Ink.mint,
    };
    Pen.shape(c, Pen.circle(Offset.zero, 34), fill: skin, solid: true, hatch: Ink.shade(skin, 0.15), seed: f.index + 3);
    final ink = Pen.inkPaint(Ink.pencil, 3);
    for (final dx in [-12.0, 12.0]) {
      final e = Offset(dx, -6);
      switch (f) {
        case Feeling.happy || Feeling.silly:
          Pen.dot(c, e, 4, Ink.pencil);
        case Feeling.sad:
          Pen.dot(c, e, 3.6, Ink.pencil);
          c.drawLine(Offset(dx * 0.5, -19), Offset(dx * 1.1, -14), ink); // worried brows, raised in the middle
        case Feeling.surprised:
          c.drawCircle(e, 5.5, Pen.fillPaint(Ink.white));
          c.drawCircle(e, 5.5, ink..strokeWidth = 2);
          Pen.dot(c, e, 2.6, Ink.pencil);
        case Feeling.sleepy:
          c.drawArc(Rect.fromCenter(center: e, width: 10, height: 7), 0.2, math.pi - 0.4, false, ink);
      }
    }
    final mouth = Paint()
      ..color = Ink.pencil
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    switch (f) {
      case Feeling.happy:
        c.drawArc(Rect.fromCenter(center: const Offset(0, 8), width: 26, height: 18), 0.2, math.pi - 0.4, false, mouth);
        for (final dx in [-21.0, 21.0]) {
          Pen.dot(c, Offset(dx, 6), 4.5, Ink.coral.withValues(alpha: 0.6));
        }
      case Feeling.sad:
        c.drawArc(
          Rect.fromCenter(center: const Offset(0, 18), width: 22, height: 14),
          math.pi + 0.3,
          math.pi - 0.6,
          false,
          mouth,
        );
        Pen.shape(c, Pen.oval(const Offset(16, 6), 3, 5), fill: Ink.blue, solid: true, width: 1);
      case Feeling.surprised:
        c.drawCircle(const Offset(0, 14), 7, Pen.fillPaint(Ink.pencil));
      case Feeling.sleepy:
        c.drawLine(const Offset(-7, 14), const Offset(7, 14), mouth);
        Pen.text(c, 'z', const Offset(26, -26), size: 16);
        Pen.text(c, 'z', const Offset(36, -38), size: 12);
      case Feeling.silly:
        c.drawArc(Rect.fromCenter(center: const Offset(0, 8), width: 26, height: 16), 0.2, math.pi - 0.4, false, mouth);
        Pen.shape(c, Pen.oval(const Offset(4, 18), 6, 7), fill: Ink.coral, solid: true, width: 1.4);
    }
  }

  /// A chunky toy block with a letter or number on it.
  static void tile(Canvas c, String glyph, Color color) {
    final r = Rect.fromCenter(center: Offset.zero, width: 70, height: 70);
    Pen.shape(c, Pen.rrect(r, 12), fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: glyph.codeUnitAt(0));
    Pen.shape(c, Pen.rrect(r.deflate(8), 8), fill: Ink.white, solid: true, width: 1.6, doubleLine: false);
    Pen.text(c, glyph, const Offset(0, 1), size: 40, color: Ink.shade(color, 0.35));
  }

  /// Draws [build] as a flat dark silhouette (for shadow games).
  static void silhouette(Canvas c, void Function(Canvas c) build, {Color color = const Color(0xFF4A4F6A)}) {
    c.saveLayer(null, Paint()..colorFilter = ColorFilter.mode(color, BlendMode.srcIn));
    build(c);
    c.restore();
  }

  /// [count] small dots/things laid out in a tidy cluster, for counting.
  static List<Offset> countLayout(int count, {double gap = 44}) {
    final rows = count <= 3 ? 1 : 2;
    final perRow = (count / rows).ceil();
    return [
      for (var i = 0; i < count; i++)
        Offset(
          ((i % perRow) - (math.min(perRow, count - (i ~/ perRow) * perRow) - 1) / 2) * gap,
          ((i ~/ perRow) - (rows - 1) / 2) * gap,
        ),
    ];
  }
}
