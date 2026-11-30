import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../core/sketch/ink.dart';
import '../core/sketch/pen.dart';
import 'learning.dart';
import 'nature.dart';

/// Everyday things for the newer games, drawn around the origin.
class Things {
  Things._();

  // ---- tap games -----------------------------------------------------------

  static void bubble(Canvas c, double r, {Color tint = Ink.sky}) {
    c.drawCircle(Offset.zero, r, Pen.fillPaint(tint.withValues(alpha: 0.22)));
    Pen.stroke(c, Pen.circle(Offset.zero, r), ink: Ink.shade(tint), width: 2, seed: r.round());
    c.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: r * 0.72),
      math.pi * 1.1,
      math.pi * 0.4,
      false,
      Pen.inkPaint(Ink.white, 3),
    );
    Pen.dot(c, Offset(-r * 0.35, -r * 0.45), r * 0.1, Ink.white);
  }

  /// Small firework rocket with a sparkly tail.
  static void skyRocket(Canvas c, Color color) {
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-6, -14, 12, 26), 4), fill: color, solid: true, seed: 2, width: 1.8);
    Pen.shape(
      c,
      Pen.poly(const [Offset(-7, -14), Offset(7, -14), Offset(0, -26)]),
      fill: Ink.yellow,
      solid: true,
      width: 1.6,
    );
    Pen.line(c, const Offset(0, 12), const Offset(0, 30), ink: Ink.brown, width: 2);
    for (final dx in [-5.0, 0.0, 5.0]) {
      Pen.twinkle(c, Offset(dx, 34 + dx.abs()), 3, Ink.gold);
    }
  }

  static void popcorn(Canvas c, {int seed = 1}) {
    final r = math.Random(seed);
    final p = Path();
    for (var i = 0; i < 5; i++) {
      final a = i / 5 * math.pi * 2 + r.nextDouble() * 0.4;
      p.addOval(Rect.fromCircle(center: Offset(math.cos(a) * 8, math.sin(a) * 7), radius: 8 + r.nextDouble() * 2));
    }
    Pen.shape(
      c,
      p,
      fill: Ink.cream,
      solid: true,
      hatch: Ink.tint(Ink.gold, 0.5),
      seed: seed,
      width: 1.6,
      doubleLine: false,
    );
    Pen.dot(c, const Offset(2, 2), 3, Ink.tint(Ink.gold, 0.4));
  }

  static void pot(Canvas c) {
    final body = Path()
      ..moveTo(-70, -20)
      ..lineTo(70, -20)
      ..lineTo(60, 50)
      ..quadraticBezierTo(0, 62, -60, 50)
      ..close();
    Pen.shape(c, body, fill: Ink.coral, solid: true, hatch: Ink.shade(Ink.coral, 0.15), seed: 3);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-78, -30, 156, 16), 8),
      fill: Ink.shade(Ink.coral, 0.1),
      solid: true,
      seed: 4,
    );
    for (final s in [-1.0, 1.0]) {
      Pen.stroke(
        c,
        Path()..addArc(Rect.fromCircle(center: Offset(s * 76, 2), radius: 12), -math.pi / 2, s * math.pi),
        width: 3,
      );
    }
    for (var i = 0; i < 7; i++) {
      c.save();
      c.translate(-48 + i * 16.0, -28 + (i % 2) * 3.0);
      c.scale(0.8);
      popcorn(c, seed: i + 2);
      c.restore();
    }
  }

  static void kite(Canvas c, Color color, {double tail = 0}) {
    final body = Pen.poly(const [Offset(0, -30), Offset(22, -4), Offset(0, 30), Offset(-22, -4)]);
    Pen.shape(c, body, fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: 2);
    Pen.line(c, const Offset(0, -30), const Offset(0, 30), width: 1.4);
    Pen.line(c, const Offset(-22, -4), const Offset(22, -4), width: 1.4);
    final t = Path()..moveTo(0, 30);
    for (var i = 1; i <= 4; i++) {
      t.quadraticBezierTo(math.sin(tail + i) * 10, 30 + i * 12 - 6, 0, 30 + i * 12.0);
    }
    Pen.stroke(c, t, width: 1.6, seed: 4);
    for (var i = 1; i <= 3; i++) {
      c.save();
      c.translate(0, 30 + i * 14.0);
      Pen.shape(
        c,
        Pen.poly(const [Offset(-6, -3), Offset(0, 0), Offset(-6, 3)]),
        fill: Ink.bright[i],
        solid: true,
        width: 1,
      );
      Pen.shape(
        c,
        Pen.poly(const [Offset(6, -3), Offset(0, 0), Offset(6, 3)]),
        fill: Ink.bright[i],
        solid: true,
        width: 1,
      );
      c.restore();
    }
  }

  static void appleTree(Canvas c) {
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-22, 40, 44, 150), 10),
      fill: Ink.brown,
      solid: true,
      hatch: Ink.shade(Ink.brown, 0.2),
      seed: 3,
    );
    var crown = Path();
    for (final (o, r) in [
      (const Offset(0, -40), 92.0),
      (const Offset(-90, 10), 70.0),
      (const Offset(90, 10), 70.0),
      (const Offset(-40, 50), 64.0),
      (const Offset(40, 50), 64.0),
    ]) {
      // Union, so the crown has one outline instead of overlapping circles.
      crown = Path.combine(PathOperation.union, crown, Path()..addOval(Rect.fromCircle(center: o, radius: r)));
    }
    Pen.shape(c, crown, fill: Ink.mint, solid: true, hatch: Ink.leaf, seed: 5, hatchGap: 6);
  }

  static void fence(Canvas c, {double w = 120}) {
    for (var x = -w / 2; x <= w / 2; x += 24) {
      Pen.shape(
        c,
        Pen.poly([Offset(x - 8, 0), Offset(x - 8, -46), Offset(x, -54), Offset(x + 8, -46), Offset(x + 8, 0)]),
        fill: Ink.cream,
        solid: true,
        seed: x.round().abs() + 1,
        width: 1.8,
      );
    }
    for (final y in [-36.0, -14.0]) {
      Pen.shape(
        c,
        Pen.rrect(Rect.fromLTWH(-w / 2 - 12, y, w + 24, 8), 2),
        fill: Ink.cream,
        solid: true,
        width: 1.6,
        doubleLine: false,
      );
    }
  }

  static void bathtub(Canvas c) {
    final tub = Path()
      ..moveTo(-170, -30)
      ..lineTo(170, -30)
      ..lineTo(150, 50)
      ..quadraticBezierTo(0, 70, -150, 50)
      ..close();
    Pen.shape(c, tub, fill: Ink.white, solid: true, hatch: Ink.tint(Ink.sky, 0.4), seed: 6);
    for (final dx in [-120.0, 120.0]) {
      Pen.shape(c, Pen.rrect(Rect.fromLTWH(dx - 8, 52, 16, 22), 6), fill: Ink.gold, solid: true, width: 1.6);
    }
    for (var i = 0; i < 9; i++) {
      final r = 14.0 + (i % 3) * 6;
      c.save();
      c.translate(-140 + i * 35.0, -34 - (i % 2) * 6.0);
      bubble(c, r);
      c.restore();
    }
  }

  // ---- sorting -----------------------------------------------------------

  static void crayon(Canvas c, Color color) {
    c.save();
    c.rotate(-0.5);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-30, -8, 46, 16), 3),
      fill: color,
      solid: true,
      hatch: Ink.shade(color, 0.15),
      seed: 2,
      width: 1.8,
    );
    Pen.shape(
      c,
      Pen.poly(const [Offset(16, -8), Offset(30, 0), Offset(16, 8)]),
      fill: Ink.tint(color, 0.3),
      solid: true,
      width: 1.6,
    );
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-18, -8, 22, 16), 1),
      fill: Ink.white,
      solid: true,
      width: 1.2,
      doubleLine: false,
    );
    c.restore();
  }

  /// A toy ball in [color] (used when colour matters, not toy type).
  static void ball(Canvas c, Color color, {double r = 20}) {
    Pen.shape(c, Pen.circle(Offset.zero, r), fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: 3);
    Pen.stroke(
      c,
      Path()..addArc(Rect.fromCircle(center: Offset.zero, radius: r * 0.7), -2.6, 1.4),
      ink: Ink.white,
      width: 3,
    );
  }

  static void paintPot(Canvas c, Color color) {
    final cup = Path()
      ..moveTo(-34, -20)
      ..lineTo(34, -20)
      ..lineTo(28, 30)
      ..quadraticBezierTo(0, 38, -28, 30)
      ..close();
    Pen.shape(c, cup, fill: Ink.white, solid: true, seed: 2);
    Pen.shape(
      c,
      Pen.oval(const Offset(0, -20), 34, 9),
      fill: color,
      solid: true,
      hatch: Ink.shade(color, 0.2),
      seed: 3,
    );
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-28, 0, 56, 18), 4),
      fill: color,
      solid: true,
      width: 1.6,
      doubleLine: false,
    );
  }

  static void newspaper(Canvas c) {
    c.save();
    c.rotate(-0.15);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-26, -20, 52, 40), 2), fill: Ink.white, solid: true, seed: 2);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-20, -14, 18, 14), 1),
      fill: Ink.sky,
      solid: true,
      width: 1,
      doubleLine: false,
    );
    for (final y in [-12.0, -6.0, 0.0, 6.0, 12.0]) {
      Pen.line(c, Offset(y < 4 ? 2 : -20, y), Offset(20, y), ink: Ink.pencil.withValues(alpha: 0.5), width: 1.4);
    }
    c.restore();
  }

  static void cardboard(Canvas c) {
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-24, -16, 48, 36), 2),
      fill: const Color(0xFFD9A066),
      solid: true,
      hatch: Ink.brown,
      seed: 3,
    );
    Pen.line(c, const Offset(-24, -16), const Offset(-12, -28), width: 1.6);
    Pen.line(c, const Offset(24, -16), const Offset(12, -28), width: 1.6);
    Pen.line(c, const Offset(-10, 2), const Offset(10, 2), ink: Ink.brown, width: 3);
  }

  static void bottle(Canvas c, Color color, {bool glass = false}) {
    final b = Path()
      ..moveTo(-6, -30)
      ..lineTo(6, -30)
      ..lineTo(6, -18)
      ..quadraticBezierTo(16, -12, 16, 0)
      ..lineTo(16, 26)
      ..quadraticBezierTo(0, 32, -16, 26)
      ..lineTo(-16, 0)
      ..quadraticBezierTo(-16, -12, -6, -18)
      ..close();
    Pen.shape(
      c,
      b,
      fill: color.withValues(alpha: glass ? 0.55 : 1),
      solid: true,
      hatch: Ink.shade(color, 0.2),
      seed: 2,
    );
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-7, -36, 14, 8), 2),
      fill: glass ? Ink.gold : Ink.blue,
      solid: true,
      width: 1.4,
    );
    if (!glass) {
      Pen.shape(
        c,
        Pen.rrect(const Rect.fromLTWH(-16, 2, 32, 12), 1),
        fill: Ink.white,
        solid: true,
        width: 1.2,
        doubleLine: false,
      );
    }
    Pen.line(c, const Offset(-9, -6), const Offset(-9, 18), ink: Ink.white, width: 2.4);
  }

  static void jar(Canvas c) {
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-20, -18, 40, 44), 10),
      fill: Ink.sky.withValues(alpha: 0.5),
      solid: true,
      seed: 3,
    );
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-17, -28, 34, 12), 3), fill: Ink.coral, solid: true, width: 1.6);
    Pen.line(c, const Offset(-12, -10), const Offset(-12, 16), ink: Ink.white, width: 2.4);
  }

  static void plasticCup(Canvas c) {
    final cup = Pen.poly(const [Offset(-18, -22), Offset(18, -22), Offset(13, 24), Offset(-13, 24)]);
    Pen.shape(c, cup, fill: Ink.pink, solid: true, hatch: Ink.shade(Ink.pink, 0.15), seed: 4);
    Pen.line(c, const Offset(6, -22), const Offset(14, -38), ink: Ink.blue, width: 3);
  }

  static void bone(Canvas c) {
    final p = Path()..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(-20, -6, 40, 12), const Radius.circular(4)));
    for (final s in [-1.0, 1.0]) {
      for (final dy in [-6.0, 6.0]) {
        p.addOval(Rect.fromCircle(center: Offset(s * 22, dy), radius: 8));
      }
    }
    Pen.shape(c, p, fill: Ink.cream, solid: true, hatch: Ink.sand, seed: 3, doubleLine: false);
  }

  static void carrot(Canvas c) {
    for (final a in [-0.4, 0.0, 0.4]) {
      c.save();
      c.translate(0, -20);
      c.rotate(a);
      Nature.leaf(c, 16, width: 0.4);
      c.restore();
    }
    final body = Path()
      ..moveTo(-11, -18)
      ..quadraticBezierTo(0, -24, 11, -18)
      ..quadraticBezierTo(6, 10, 0, 28)
      ..quadraticBezierTo(-6, 10, -11, -18)
      ..close();
    Pen.shape(c, body, fill: Ink.orange, solid: true, hatch: Ink.shade(Ink.orange, 0.2), seed: 2);
    for (final y in [-6.0, 6.0]) {
      Pen.line(c, Offset(-6, y), Offset(-1, y + 2), ink: Ink.shade(Ink.orange, 0.35), width: 1.4);
    }
  }

  static void milk(Canvas c) {
    final box = Path()
      ..moveTo(-16, -14)
      ..lineTo(0, -28)
      ..lineTo(16, -14)
      ..lineTo(16, 26)
      ..lineTo(-16, 26)
      ..close();
    Pen.shape(c, box, fill: Ink.white, solid: true, seed: 2);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-16, 0, 32, 14), 1),
      fill: Ink.sky,
      solid: true,
      width: 1.2,
      doubleLine: false,
    );
    Pen.dot(c, const Offset(0, -12), 4, Ink.sky);
  }

  static void sunHat(Canvas c) {
    Pen.shape(c, Pen.oval(const Offset(0, 8), 34, 10), fill: Ink.sand, solid: true, hatch: Ink.gold, seed: 2);
    Pen.shape(
      c,
      Path()
        ..addArc(Rect.fromCenter(center: const Offset(0, 8), width: 40, height: 44), math.pi, math.pi)
        ..close(),
      fill: Ink.sand,
      solid: true,
      seed: 3,
    );
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-20, -2, 40, 7), 2),
      fill: Ink.coral,
      solid: true,
      width: 1.2,
      doubleLine: false,
    );
  }

  static void sunglasses(Canvas c) {
    for (final dx in [-14.0, 14.0]) {
      Pen.shape(
        c,
        Pen.rrect(Rect.fromCenter(center: Offset(dx, 0), width: 24, height: 18), 7),
        fill: Ink.pencil,
        solid: true,
        seed: 2,
        width: 1.8,
      );
      Pen.line(c, Offset(dx - 6, -4), Offset(dx - 2, -6), ink: Ink.white, width: 2);
    }
    Pen.line(c, const Offset(-3, -2), const Offset(3, -2), width: 2.4);
  }

  static void beachBall(Canvas c) {
    for (var i = 0; i < 6; i++) {
      final p = Path()
        ..moveTo(0, 0)
        ..arcTo(Rect.fromCircle(center: Offset.zero, radius: 22), i * math.pi / 3, math.pi / 3, false)
        ..close();
      c.drawPath(p, Pen.fillPaint([Ink.coral, Ink.white, Ink.yellow, Ink.white, Ink.blue, Ink.white][i]));
    }
    Pen.stroke(c, Pen.circle(Offset.zero, 22), seed: 3);
    Pen.dot(c, Offset.zero, 4, Ink.white);
  }

  static void mitten(Canvas c, Color color) {
    final m = Path()
      ..moveTo(-12, 22)
      ..lineTo(-14, -8)
      ..quadraticBezierTo(-14, -26, 2, -26)
      ..quadraticBezierTo(16, -26, 14, -6)
      ..lineTo(14, 22)
      ..close();
    Pen.shape(c, m, fill: color, solid: true, hatch: Ink.shade(color, 0.15), seed: 2);
    Pen.shape(c, Pen.oval(const Offset(-16, -2), 6, 10), fill: color, solid: true, width: 1.6, seed: 3);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-15, 14, 31, 12), 3), fill: Ink.white, solid: true, width: 1.6);
  }

  static void scarf(Canvas c, Color color) {
    final s = Path()
      ..moveTo(-30, -8)
      ..quadraticBezierTo(0, 4, 30, -8)
      ..lineTo(30, 4)
      ..quadraticBezierTo(0, 16, -30, 4)
      ..close();
    Pen.shape(c, s, fill: color, solid: true, hatch: Ink.shade(color, 0.2), seed: 2);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(10, 4, 12, 28), 3), fill: color, solid: true, seed: 3, width: 1.8);
    for (final x in [12.0, 16.0, 20.0]) {
      Pen.line(c, Offset(x, 32), Offset(x, 38), ink: Ink.shade(color, 0.3), width: 1.6);
    }
  }

  static void beanie(Canvas c, Color color) {
    Pen.shape(
      c,
      Path()
        ..addArc(Rect.fromCenter(center: const Offset(0, 8), width: 50, height: 52), math.pi, math.pi)
        ..close(),
      fill: color,
      solid: true,
      hatch: Ink.shade(color, 0.15),
      seed: 2,
    );
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-27, 2, 54, 14), 5), fill: Ink.white, solid: true, seed: 3, width: 1.8);
    Pen.shape(c, Pen.circle(const Offset(0, -20), 7), fill: Ink.white, solid: true, width: 1.6);
  }

  static void topHat(Canvas c) {
    Pen.shape(c, Pen.oval(const Offset(0, 12), 30, 7), fill: Ink.pencil, solid: true, seed: 2);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-18, -22, 36, 34), 3), fill: Ink.pencil, solid: true, seed: 3);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-18, 2, 36, 7), 1),
      fill: Ink.coral,
      solid: true,
      width: 1.2,
      doubleLine: false,
    );
  }

  static void boots(Canvas c, Color color) {
    for (final dx in [-14.0, 14.0]) {
      final b = Path()
        ..moveTo(dx - 9, -20)
        ..lineTo(dx + 5, -20)
        ..lineTo(dx + 5, 4)
        ..lineTo(dx + 14, 8)
        ..quadraticBezierTo(dx + 16, 18, dx + 6, 18)
        ..lineTo(dx - 9, 18)
        ..close();
      Pen.shape(c, b, fill: color, solid: true, hatch: Ink.shade(color, 0.2), seed: dx.round().abs());
    }
  }

  static void envelope(Canvas c, ShapeKind stamp, Color stampColor) {
    final r = Rect.fromCenter(center: Offset.zero, width: 60, height: 40);
    Pen.shape(c, Pen.rrect(r, 3), fill: Ink.white, solid: true, seed: 2);
    Pen.stroke(
      c,
      Path()
        ..moveTo(r.left, r.top)
        ..lineTo(0, 4)
        ..lineTo(r.right, r.top),
      width: 1.6,
    );
    c.save();
    c.translate(18, -8);
    Learn.shape(c, stamp, stampColor, r: 8);
    c.restore();
  }

  static void mailbox(Canvas c, ShapeKind shape, Color color) {
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-6, 20, 12, 50), 2), fill: Ink.brown, solid: true, seed: 3, width: 1.8);
    final box = Path()
      ..moveTo(-34, 24)
      ..lineTo(-34, -10)
      ..arcToPoint(const Offset(34, -10), radius: const Radius.circular(34))
      ..lineTo(34, 24)
      ..close();
    Pen.shape(c, box, fill: color, solid: true, hatch: Ink.shade(color, 0.2), seed: 2);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-20, -8, 40, 8), 3), fill: Ink.pencil, solid: true, width: 1.4);
    c.save();
    c.translate(0, 12);
    Learn.shape(c, shape, Ink.white, r: 9);
    c.restore();
    Pen.line(c, const Offset(34, -2), const Offset(34, -26), width: 2);
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(34, -28, 12, 8), 2), fill: Ink.coral, solid: true, width: 1.2);
  }

  // ---- placing -----------------------------------------------------------

  static void pizza(Canvas c, double r) {
    Pen.shape(c, Pen.circle(Offset.zero, r), fill: const Color(0xFFE9B96E), solid: true, hatch: Ink.brown, seed: 3);
    Pen.shape(
      c,
      Pen.circle(Offset.zero, r - 12),
      fill: const Color(0xFFE8574A),
      solid: true,
      width: 1.6,
      doubleLine: false,
      seed: 4,
    );
    final rnd = math.Random(5);
    for (var i = 0; i < 16; i++) {
      final a = rnd.nextDouble() * math.pi * 2, d = rnd.nextDouble() * (r - 24);
      c.drawCircle(
        Offset(math.cos(a) * d, math.sin(a) * d),
        9 + rnd.nextDouble() * 6,
        Pen.fillPaint(const Color(0xFFFFE9A8)),
      );
    }
  }

  /// Kinds: 0 pepperoni, 1 mushroom, 2 olive, 3 pepper, 4 basil.
  static void topping(Canvas c, int kind) {
    switch (kind % 5) {
      case 0:
        Pen.shape(c, Pen.circle(Offset.zero, 13), fill: const Color(0xFFC2413A), solid: true, seed: 2);
        for (final o in const [Offset(-4, -3), Offset(4, 4), Offset(5, -5)]) {
          Pen.dot(c, o, 1.8, Ink.cream);
        }
      case 1:
        Pen.shape(
          c,
          Path()
            ..addArc(Rect.fromCenter(center: const Offset(0, 2), width: 30, height: 24), math.pi, math.pi)
            ..close(),
          fill: Ink.cream,
          solid: true,
          seed: 3,
        );
        Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-5, 2, 10, 12), 3), fill: Ink.cream, solid: true, width: 1.6);
      case 2:
        Pen.shape(c, Pen.circle(Offset.zero, 10), fill: Ink.pencil, solid: true, seed: 4, width: 1.8);
        Pen.dot(c, Offset.zero, 4, const Color(0xFFE9B96E));
      case 3:
        Pen.shape(c, Pen.oval(Offset.zero, 13, 8), fill: Ink.mint, solid: true, hatch: Ink.leaf, seed: 5);
        Pen.dot(c, Offset.zero, 4, Ink.tint(Ink.mint, 0.5));
      default:
        Nature.leaf(c, 24, color: Ink.leaf, width: 0.45);
    }
  }

  static void cake(Canvas c) {
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-120, -30, 240, 100), 14),
      fill: Ink.pink,
      solid: true,
      hatch: Ink.shade(Ink.pink, 0.15),
      seed: 3,
    );
    final icing = Path()..moveTo(-120, -14);
    for (var x = -120.0; x < 120; x += 30) {
      icing.quadraticBezierTo(x + 15, 12, x + 30, -14);
    }
    icing
      ..lineTo(120, -30)
      ..lineTo(-120, -30)
      ..close();
    Pen.shape(c, icing, fill: Ink.cream, solid: true, seed: 4, width: 1.8);
    Pen.shape(c, Pen.oval(const Offset(0, -30), 120, 14), fill: Ink.cream, solid: true, seed: 5);
    for (var i = 0; i < 8; i++) {
      Pen.dot(c, Offset(-100 + i * 28.0, 34 + (i % 2) * 14.0), 4, Ink.bright[i % 7]);
    }
    Pen.shape(c, Pen.oval(const Offset(0, 74), 140, 12), fill: Ink.white, solid: true, seed: 6);
  }

  static void candle(Canvas c, Color color, {bool lit = true}) {
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-6, -18, 12, 36), 3), fill: color, solid: true, seed: 2, width: 1.8);
    for (final y in [-10.0, 0.0, 10.0]) {
      Pen.line(c, Offset(-6, y), Offset(6, y - 4), ink: Ink.white, width: 2);
    }
    Pen.line(c, const Offset(0, -18), const Offset(0, -24), width: 1.6);
    if (lit) {
      Pen.shape(c, Pen.oval(const Offset(0, -31), 5, 8), fill: Ink.yellow, solid: true, hatch: Ink.orange, width: 1.4);
    }
  }

  static void seed(Canvas c) {
    Pen.shape(
      c,
      Pen.oval(Offset.zero, 9, 13),
      fill: Ink.brown,
      solid: true,
      hatch: Ink.shade(Ink.brown, 0.2),
      seed: 2,
      width: 1.8,
    );
    Pen.line(c, const Offset(-2, -6), const Offset(2, 6), ink: Ink.tint(Ink.brown, 0.4), width: 1.6);
  }

  static void seedPacket(Canvas c, Color flower) {
    Pen.shape(c, Pen.rrect(const Rect.fromLTWH(-22, -28, 44, 56), 3), fill: Ink.white, solid: true, seed: 3);
    c.save();
    c.translate(0, -6);
    Nature.flower(c, flower, r: 11, face: false);
    c.restore();
    c.save();
    c.translate(0, 16);
    seed(c);
    c.restore();
  }

  static void dirtHole(Canvas c) {
    Pen.shape(
      c,
      Pen.oval(Offset.zero, 26, 11),
      fill: const Color(0xFF8A5A33),
      solid: true,
      hatch: Ink.shade(Ink.brown, 0.4),
      seed: 3,
    );
  }

  // ---- food --------------------------------------------------------------

  static void strawberry(Canvas c) {
    final b = Path()
      ..moveTo(0, 24)
      ..quadraticBezierTo(-24, 4, -18, -10)
      ..quadraticBezierTo(0, -20, 18, -10)
      ..quadraticBezierTo(24, 4, 0, 24)
      ..close();
    Pen.shape(c, b, fill: const Color(0xFFE8574A), solid: true, hatch: Ink.shade(Ink.coral), seed: 2);
    for (final o in const [Offset(-8, -4), Offset(6, -2), Offset(-2, 8), Offset(9, 9), Offset(-10, 8)]) {
      Pen.dot(c, o, 1.6, Ink.yellow);
    }
    for (final a in [-0.9, 0.0, 0.9]) {
      c.save();
      c.translate(0, -14);
      c.rotate(a + math.pi);
      Nature.leaf(c, 12, color: Ink.leaf, width: 0.5);
      c.restore();
    }
  }

  static void watermelon(Canvas c) {
    final slice = Path()
      ..moveTo(-28, -10)
      ..quadraticBezierTo(0, 44, 28, -10)
      ..close();
    Pen.shape(c, slice, fill: Ink.mint, solid: true, seed: 2);
    final flesh = Path()
      ..moveTo(-22, -10)
      ..quadraticBezierTo(0, 34, 22, -10)
      ..close();
    Pen.shape(c, flesh, fill: const Color(0xFFF06A7A), solid: true, width: 1.4, doubleLine: false, seed: 3);
    for (final o in const [Offset(-8, 0), Offset(0, 8), Offset(8, 0), Offset(0, -4)]) {
      Pen.shape(c, Pen.oval(o, 1.8, 3), fill: Ink.pencil, solid: true, width: 0.8);
    }
  }

  static void pear(Canvas c) {
    final b = Path()
      ..moveTo(0, -20)
      ..quadraticBezierTo(10, -20, 10, -6)
      ..quadraticBezierTo(22, 6, 16, 18)
      ..quadraticBezierTo(0, 28, -16, 18)
      ..quadraticBezierTo(-22, 6, -10, -6)
      ..quadraticBezierTo(-10, -20, 0, -20)
      ..close();
    Pen.shape(c, b, fill: const Color(0xFFB8D86B), solid: true, hatch: Ink.leaf, seed: 2);
    Pen.line(c, const Offset(0, -20), const Offset(3, -28), ink: Ink.brown, width: 2.6);
  }

  static void cherries(Canvas c) {
    Pen.stroke(
      c,
      Path()
        ..moveTo(-10, 6)
        ..quadraticBezierTo(-6, -16, 4, -24)
        ..quadraticBezierTo(6, -10, 12, 8),
      ink: Ink.leaf,
    );
    for (final o in const [Offset(-11, 12), Offset(12, 13)]) {
      Pen.shape(c, Pen.circle(o, 11), fill: const Color(0xFFD23C4B), solid: true, seed: o.dx.round().abs());
      Pen.dot(c, o + const Offset(-4, -4), 2.4, Ink.white);
    }
  }
}
