import 'dart:math';

import 'package:flutter/material.dart' hide Ink;

import '../art/nature.dart';
import '../art/pond_palette.dart';
import '../art/pond_scene.dart';
import '../core/sketch/ink.dart';
import '../core/sketch/pen.dart';
import '../l10n/l10n.dart';
import 'sketch_widgets.dart';

/// Wooden plank sign with leaves and the colourful bubbly title.
class TitleSign extends StatelessWidget {
  const TitleSign({super.key, this.hanging = false});

  /// Hung from two ropes with leafy tops (home). Without it the leaves sprout
  /// from the plank itself (splash, where the mascot stands on top).
  final bool hanging;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final style = Txt.title.copyWith(fontSize: 46, height: 1.05, letterSpacing: 0.5);
    // Each word of the first line gets the next crayon colour.
    const colors = [PondColors.titlePink, PondColors.titleBlue, PondColors.titleGreen, PondColors.orange];
    final words = l.homeTitleLine1.split(' ');
    return Semantics(
      header: true,
      label: l.homeTitleSemantics,
      child: ExcludeSemantics(
        child: CustomPaint(
          painter: _SignPainter(hanging: hanging),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(38, 26, 38, 30),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  OutlinedText(
                    [for (final (i, w) in words.indexed) (i < words.length - 1 ? '$w ' : w, colors[i % colors.length])],
                    style: style,
                    rim: Ink.white,
                    // Thick enough to stay bold after the sign scales the title down.
                    stroke: 13,
                  ),
                  OutlinedText([(l.homeTitleLine2, PondColors.titleYellow)], style: style, rim: Ink.white, stroke: 13),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignPainter extends CustomPainter {
  _SignPainter({required this.hanging});
  final bool hanging;

  /// Rope lengths above the ties: the left one ends in a leafy knot, the
  /// right one holds up the sun.
  static const leftRope = 48.0, rightRope = 52.0, sunRadius = 30.0;

  /// A twisted rope from [a] up to [b].
  static void _ropeTo(Canvas c, Offset a, Offset b) {
    final d = b - a;
    final n = Offset(-d.dy, d.dx) / d.distance * 3.4;
    final band = Path()
      ..moveTo((a + n).dx, (a + n).dy)
      ..lineTo((b + n).dx, (b + n).dy)
      ..lineTo((b - n).dx, (b - n).dy)
      ..lineTo((a - n).dx, (a - n).dy)
      ..close();
    Pen.shape(c, band, fill: PondColors.rope, solid: true, width: 1.8, seed: 41, doubleLine: false, amp: 0.4);
    // Twist marks along the rope.
    final twist = Pen.inkPaint(PondColors.ropeShade, 1.3);
    for (var t = 0.08; t < 1; t += 0.11) {
      final o = Offset.lerp(a, b, t)!;
      c.drawLine(o - n * 0.9, o + n * 0.9 + d / d.distance * 3, twist);
    }
  }

  static void _leaf(Canvas c, Offset at, double angle, double len, int seed) {
    c.save();
    c.translate(at.dx, at.dy);
    c.rotate(angle);
    Nature.leaf(c, len, color: PondColors.leafGreen, width: 0.45, seed: seed);
    c.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    SpriteCache.draw(canvas, 'home-sign-$hanging-${size.width.round()}x${size.height.round()}', (c) {
      final r = (Offset.zero & size).deflate(6);
      // Ropes go behind the plank; their loops are drawn on top of it.
      final ties = [Offset(r.left + r.width * 0.21, r.top + 14), Offset(r.left + r.width * 0.84, r.top + 14)];
      final leftTop = ties[0] + const Offset(-2, -leftRope);
      final rightTop = ties[1] + const Offset(4, -rightRope);
      if (hanging) {
        _ropeTo(c, ties[0], leftTop);
        _ropeTo(c, ties[1], rightTop);
      }
      final plank = Path()
        ..moveTo(r.left + 18, r.top + 6)
        ..quadraticBezierTo(r.center.dx, r.top - 6, r.right - 18, r.top + 6)
        ..quadraticBezierTo(r.right, r.top + 8, r.right, r.top + 26)
        ..lineTo(r.right - 4, r.bottom - 22)
        ..quadraticBezierTo(r.right - 6, r.bottom, r.right - 26, r.bottom)
        ..quadraticBezierTo(r.center.dx, r.bottom + 8, r.left + 26, r.bottom)
        ..quadraticBezierTo(r.left + 4, r.bottom, r.left + 4, r.bottom - 22)
        ..lineTo(r.left, r.top + 26)
        ..quadraticBezierTo(r.left, r.top + 8, r.left + 18, r.top + 6)
        ..close();
      Pen.shape(
        c,
        plank,
        fill: PondColors.signWood,
        solid: true,
        hatch: PondColors.signShade.withValues(alpha: 0.6),
        hatchAngle: 0.1,
        seed: 21,
        width: 2.8,
      );
      // Wood grain streaks.
      final grain = Pen.inkPaint(PondColors.signShade, 1.6);
      for (final (fx, fy, w) in [
        (0.12, 0.22, 0.18),
        (0.7, 0.16, 0.2),
        (0.2, 0.84, 0.22),
        (0.66, 0.86, 0.16),
        (0.04, 0.55, 0.08),
        (0.88, 0.5, 0.08),
        (0.42, 0.93, 0.14),
      ]) {
        final o = Offset(r.left + r.width * fx, r.top + r.height * fy);
        c.drawPath(
          Path()
            ..moveTo(o.dx, o.dy)
            ..quadraticBezierTo(o.dx + r.width * w / 2, o.dy - 3, o.dx + r.width * w, o.dy),
          grain,
        );
      }
      // Rope loops through the plank, leaves, and the sun on the right rope
      // (home); or leaves sprouting from the top corners (splash).
      if (hanging) {
        for (final t in ties) {
          c.drawCircle(t, 6, Pen.inkPaint(Ink.navy, 6.5));
          c.drawCircle(t, 6, Pen.inkPaint(PondColors.rope, 3.6));
          Pen.dot(c, t, 3.2, PondColors.signShade);
        }
        _leaf(c, leftTop + const Offset(0, 6), -2.3, 36, 2);
        _leaf(c, leftTop + const Offset(0, 6), -1.05, 34, 5);
        _leaf(c, ties[1] + const Offset(10, -10), -0.85, 30, 8);
        c.save();
        c.translate(rightTop.dx + 4, rightTop.dy - sunRadius + 4);
        happySun(c, sunRadius);
        c.restore();
      }
      for (final (o, a, flip) in [
        if (!hanging) ...[
          (Offset(r.left + 30, r.top + 2), -1.9, false),
          (Offset(r.left + 40, r.top + 2), -1.2, false),
          (Offset(r.right - 30, r.top + 2), -1.25, true),
          (Offset(r.right - 40, r.top + 2), -1.95, true),
        ],
      ]) {
        c.save();
        c.translate(o.dx, o.dy);
        c.rotate(a);
        if (flip) c.scale(1, -1);
        Nature.leaf(c, 30, color: PondColors.leafGreen, width: 0.42, seed: o.dx.round());
        c.restore();
      }
      // Little "ta-da" dashes beside "Games".
      for (final side in [-1.0, 1.0]) {
        final base = Offset(side > 0 ? r.right - 22 : r.left + 22, r.top + r.height * 0.68);
        for (final a in [-0.6, -0.2, 0.2, 0.6]) {
          final d = Offset(cos(a) * side, sin(a));
          Pen.line(c, base + d * 4, base + d * 17, ink: PondColors.dash, width: 3, seed: (a * 10).round().abs() + 3);
        }
      }
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
