import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../core/sketch/ink.dart';
import '../core/sketch/pen.dart';

/// Friendly farm and pet animals, drawn around the origin (about 60px wide).
class Farm {
  Farm._();

  static void _ear(Canvas c, Offset at, double w, double h, double tilt, Color fill, {Color? inner, int seed = 1}) {
    c.save();
    c.translate(at.dx, at.dy);
    c.rotate(tilt);
    Pen.shape(c, Pen.oval(Offset(0, -h / 2), w, h / 2), fill: fill, solid: true, seed: seed, width: 1.8);
    if (inner != null) Pen.dot(c, Offset(0, -h / 2), w * 0.45, inner);
    c.restore();
  }

  static void bunny(Canvas c, {Mood mood = Mood.happy, Color fur = const Color(0xFFF4F0EA)}) {
    for (final s in [-1.0, 1.0]) {
      _ear(c, Offset(s * 9, -14), 7, 34, s * 0.18, fur, inner: Ink.pink.withValues(alpha: 0.7), seed: 3);
    }
    Pen.shape(
      c,
      Pen.oval(const Offset(0, 4), 22, 19),
      fill: fur,
      solid: true,
      hatch: Ink.tint(Ink.pencil, 0.75),
      seed: 2,
    );
    Pen.face(c, const Offset(0, 2), 26, mood: mood);
    Pen.dot(c, const Offset(0, 7), 2.6, Ink.pink);
    for (final s in [-1.0, 1.0]) {
      Pen.line(c, Offset(s * 6, 9), Offset(s * 20, 6), ink: Ink.pencil.withValues(alpha: 0.6), width: 1);
    }
  }

  static void sheep(Canvas c, {double legs = 0}) {
    for (final (dx, ph) in [(-12.0, 0.0), (-4.0, 1.0), (6.0, 1.0), (14.0, 0.0)]) {
      final sw = math.sin(legs + ph * math.pi) * 4;
      Pen.line(c, Offset(dx, 8), Offset(dx + sw, 24), ink: Ink.pencil, width: 3.4);
    }
    final wool = Path();
    for (var i = 0; i < 9; i++) {
      final a = i / 9 * math.pi * 2;
      wool.addOval(Rect.fromCircle(center: Offset(math.cos(a) * 18, math.sin(a) * 11), radius: 10));
    }
    wool.addOval(Rect.fromCenter(center: Offset.zero, width: 40, height: 26));
    Pen.shape(
      c,
      wool,
      fill: Ink.white,
      solid: true,
      hatch: Ink.tint(Ink.sky, 0.3),
      seed: 4,
      width: 1.8,
      doubleLine: false,
    );
    Pen.shape(c, Pen.oval(const Offset(24, -6), 10, 12), fill: Ink.pencil, solid: true, seed: 5, width: 1.6);
    _ear(c, const Offset(18, -12), 4, 12, -1.1, Ink.pencil);
    Pen.dot(c, const Offset(27, -9), 2.2, Ink.white);
    Pen.dot(c, const Offset(27, -9), 1.1, Ink.pencil);
  }

  /// A bath duck; [color] yellow by default.
  static void duck(Canvas c, {Color color = Ink.yellow}) {
    final body = Path()
      ..moveTo(-24, 2)
      ..quadraticBezierTo(-26, -10, -16, -6)
      ..quadraticBezierTo(-4, -4, 4, -4)
      ..quadraticBezierTo(22, -4, 22, 8)
      ..quadraticBezierTo(18, 20, -2, 20)
      ..quadraticBezierTo(-22, 20, -24, 2)
      ..close();
    Pen.shape(c, body, fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: 2);
    Pen.shape(c, Pen.circle(const Offset(10, -14), 12), fill: color, solid: true, seed: 3);
    Pen.shape(c, Pen.oval(const Offset(24, -12), 7, 3.5), fill: Ink.orange, solid: true, width: 1.6);
    Pen.dot(c, const Offset(13, -17), 2.4, Ink.pencil);
    Pen.stroke(
      c,
      Path()..addArc(Rect.fromCenter(center: const Offset(-4, 6), width: 18, height: 12), 0.2, 2.4),
      width: 1.6,
    );
  }

  static void cat(Canvas c, {Color fur = Ink.orange}) {
    for (final s in [-1.0, 1.0]) {
      Pen.shape(
        c,
        Pen.poly([Offset(s * 6, -16), Offset(s * 20, -30), Offset(s * 22, -10)]),
        fill: fur,
        solid: true,
        seed: 2,
        width: 1.8,
      );
    }
    Pen.shape(c, Pen.oval(Offset.zero, 24, 20), fill: fur, solid: true, hatch: Ink.shade(fur, 0.15), seed: 3);
    for (final dx in [-9.0, 9.0]) {
      Pen.shape(c, Pen.oval(Offset(dx, -3), 3.4, 4.4), fill: Ink.mint, solid: true, width: 1.2);
      Pen.dot(c, Offset(dx, -3), 1.6, Ink.pencil);
    }
    Pen.shape(c, Pen.poly(const [Offset(-3, 5), Offset(3, 5), Offset(0, 8)]), fill: Ink.pink, solid: true, width: 1);
    for (final s in [-1.0, 1.0]) {
      for (final dy in [6.0, 10.0]) {
        Pen.line(c, Offset(s * 8, dy), Offset(s * 24, dy - 2 + (dy - 8)), ink: Ink.pencil, width: 1.1);
      }
    }
  }

  static void dog(Canvas c, {Color fur = const Color(0xFFD9A066)}) {
    for (final s in [-1.0, 1.0]) {
      c.save();
      c.translate(s * 20, -10);
      c.rotate(s * 0.35);
      Pen.shape(c, Pen.oval(const Offset(0, 10), 8, 15), fill: Ink.brown, solid: true, seed: 2, width: 1.8);
      c.restore();
    }
    Pen.shape(c, Pen.oval(Offset.zero, 22, 21), fill: fur, solid: true, hatch: Ink.shade(fur, 0.15), seed: 3);
    Pen.shape(c, Pen.oval(const Offset(0, 9), 12, 9), fill: Ink.cream, solid: true, width: 1.6);
    Pen.shape(c, Pen.oval(const Offset(0, 4), 5, 3.6), fill: Ink.pencil, solid: true, width: 1);
    Pen.face(c, const Offset(0, -2), 28);
    Pen.shape(c, Pen.oval(const Offset(0, 16), 4, 5), fill: Ink.coral, solid: true, width: 1.2);
  }

  static void pig(Canvas c) {
    for (final s in [-1.0, 1.0]) {
      Pen.shape(
        c,
        Pen.poly([Offset(s * 8, -16), Offset(s * 20, -26), Offset(s * 20, -10)]),
        fill: Ink.pink,
        solid: true,
        width: 1.6,
      );
    }
    Pen.shape(c, Pen.oval(Offset.zero, 24, 20), fill: Ink.pink, solid: true, hatch: Ink.shade(Ink.pink, 0.15), seed: 2);
    Pen.shape(c, Pen.oval(const Offset(0, 6), 9, 6.5), fill: Ink.shade(Ink.pink, 0.08), solid: true, width: 1.6);
    for (final dx in [-3.5, 3.5]) {
      Pen.dot(c, Offset(dx, 6), 1.8, Ink.pencil);
    }
    for (final dx in [-9.0, 9.0]) {
      Pen.dot(c, Offset(dx, -6), 2.6, Ink.pencil);
    }
  }

  static void cow(Canvas c) {
    for (final s in [-1.0, 1.0]) {
      Pen.line(c, Offset(s * 12, -16), Offset(s * 18, -26), ink: Ink.sand, width: 4);
      _ear(c, Offset(s * 22, -10), 5, 14, s * 1.4, Ink.white, inner: Ink.pink.withValues(alpha: 0.6));
    }
    Pen.shape(c, Pen.oval(Offset.zero, 22, 20), fill: Ink.white, solid: true, seed: 3);
    Pen.shape(c, Pen.oval(const Offset(-9, -8), 7, 6), fill: Ink.pencil, solid: true, width: 1);
    Pen.shape(c, Pen.oval(const Offset(0, 11), 14, 9), fill: Ink.pink, solid: true, width: 1.6);
    for (final dx in [-5.0, 5.0]) {
      Pen.dot(c, Offset(dx, 11), 2, Ink.pencil);
    }
    for (final dx in [-8.0, 8.0]) {
      Pen.dot(c, Offset(dx, -2), 2.6, Ink.pencil);
    }
  }
}
