import 'dart:math';

import 'package:flutter/material.dart' hide Ink;

import '../app/app_scope.dart';
import '../art/pond_palette.dart';
import '../art/pond_scene.dart';
import '../core/rewards/reward_models.dart';
import '../core/sketch/ink.dart';
import '../core/sketch/pen.dart';
import '../l10n/l10n.dart';
import '../ui/sketch_widgets.dart';
import '../ui/title_sign.dart';
import 'hub_screen.dart';
import 'settings_screen.dart';

/// First screen: a sunny pond with the wooden title sign and two big buttons.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final _bob = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();

  @override
  void dispose() {
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final l = context.l10n;
    return Scaffold(
      backgroundColor: PondColors.grass,
      body: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth, h = c.maxHeight;
          final top = MediaQuery.paddingOf(context).top;
          // Everything is placed at the same fractions of the screen as the
          // reference illustration, so the pond art and the widgets line up.
          return Stack(
            children: [
              Positioned.fill(
                child: DuskFilter(child: CustomPaint(painter: PondScenePainter(sun: false))),
              ),
              // The sign and buttons are part of the illustration: always daytime colours.
              Theme(
                data: sketchLightTheme,
                child: Stack(
                  children: [
                    Positioned(
                      top: max(h * 0.19, top + 96),
                      left: 0,
                      right: 0,
                      child: Center(
                        child: SizedBox(
                          width: min(w * 0.8, 440),
                          child: ListenableBuilder(
                            listenable: scope.settings,
                            builder: (context, child) => AnimatedBuilder(
                              animation: _bob,
                              // A gentle swing from the rope tops.
                              builder: (context, child) => Transform.rotate(
                                angle: scope.settings.effectiveReducedMotion ? 0 : sin(_bob.value * 2 * pi) * 0.012,
                                alignment: const Alignment(0, -2.2),
                                child: child,
                              ),
                              child: child,
                            ),
                            child: const TitleSign(hanging: true),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: h * 0.525,
                      left: 0,
                      right: 0,
                      child: Column(
                        children: [
                          _MenuButton(
                            label: l.homePlayGames,
                            fill: PondColors.playYellow,
                            icon: _Icon.controller,
                            onTap: () =>
                                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HubScreen())),
                          ),
                          const SizedBox(height: 16),
                          _MenuButton(
                            label: l.homeRewards,
                            fill: PondColors.rewardsPink,
                            icon: _Icon.gift,
                            onTap: () => _showRewards(context),
                          ),
                        ],
                      ),
                    ),
                    // Settings tucked against the sun.
                    Positioned(
                      top: max(h * 0.135 - 24, top + 4),
                      right: w * 0.13 - 24,
                      child: SketchButton(
                        semanticLabel: l.settings,
                        fill: Ink.white,
                        radius: 14,
                        padding: const EdgeInsets.all(10),
                        onTap: () => openSettings(context),
                        child: const DoodleIcon(Doodle.gear, color: PondColors.gearBlue),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

Future<void> _showRewards(BuildContext context) {
  final rewards = AppScope.of(context).rewards;
  return showSketchDialog(
    context,
    builder: (ctx) => ListenableBuilder(
      listenable: rewards,
      builder: (ctx, _) {
        final l = ctx.l10n;
        final today = rewards.getDailyPlayStats().values;
        final stars = today.fold(0, (sum, s) => sum + s.totalScore);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SpriteView(
              size: const Size(90, 80),
              painter: (c, s) => SpriteCache.place(c, 'rewards-gift', s.center(Offset.zero), (c) {
                c.scale(1.5);
                _gift(c);
                Pen.twinkle(c, const Offset(-30, -18), 6, Ink.gold);
                Pen.twinkle(c, const Offset(28, -22), 5, Ink.gold);
              }),
            ),
            ScribbleTitle(l.rewardsTitle),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const GemIcon(size: 44),
                const SizedBox(width: 8),
                Text('${rewards.getGemBalance()}', style: Txt.title.copyWith(fontSize: 42)),
              ],
            ),
            Text(l.rewardsGemsSaved, style: Txt.note.soft(ctx)),
            const SizedBox(height: 14),
            SketchBox(
              fill: ctx.palette.tint(Ink.sky, 0.3),
              radius: 18,
              seed: 4,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RewardLine(icon: const DoodleIcon(Doodle.star, size: 24), text: l.rewardsStarsToday(stars)),
                  _RewardLine(icon: const GemIcon(), text: l.rewardsStarsPerGem(RewardRules.pointsPerGem)),
                  _RewardLine(
                    icon: const DoodleIcon(Doodle.play, size: 22),
                    text: l.rewardsFreePlaysPerDay(RewardRules.freePlaysPerDay),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SketchButton(
              fill: ctx.palette.tint(Ink.pink),
              onTap: () => Navigator.of(ctx).pop(),
              child: Text(l.rewardsYay, style: Txt.heading),
            ),
          ],
        );
      },
    ),
  );
}

class _RewardLine extends StatelessWidget {
  const _RewardLine({required this.icon, required this.text});
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(width: 30, child: Center(child: icon)),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: Txt.body.copyWith(fontSize: 15))),
      ],
    ),
  );
}

enum _Icon { controller, gift }

/// Big chunky pill button with a doodle icon and "ta-da" dashes either side.
class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.label, required this.fill, required this.icon, required this.onTap});
  final String label;
  final Color fill;
  final _Icon icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const _Dashes(left: true),
        SizedBox(
          width: min(MediaQuery.sizeOf(context).width * 0.65, 300),
          height: 92,
          child: SketchButton(
            fill: fill,
            radius: 46,
            seed: icon.index + 31,
            semanticLabel: label.replaceAll('\n', ' '),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            onTap: onTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SpriteView(
                  size: const Size(80, 64),
                  painter: (c, s) => SpriteCache.place(c, 'home-icon-${icon.name}', s.center(Offset.zero), (c) {
                    c.scale(1.45);
                    icon == _Icon.controller ? _controller(c) : _gift(c);
                  }),
                ),
                const SizedBox(width: 14),
                Text(label, style: Txt.title.copyWith(fontSize: 30, height: 1.05, color: Ink.navy)),
              ],
            ),
          ),
        ),
        const _Dashes(left: false),
      ],
    );
  }
}

class _Dashes extends StatelessWidget {
  const _Dashes({required this.left});
  final bool left;

  @override
  Widget build(BuildContext context) => SpriteView(
    size: const Size(34, 60),
    painter: (c, s) => SpriteCache.place(c, 'home-dashes-$left', s.center(Offset.zero), (c) {
      if (left) c.scale(-1, 1);
      for (final a in [-0.55, 0.0, 0.55]) {
        final d = Offset(cos(a), sin(a));
        Pen.line(
          c,
          d * 4 - const Offset(8, 0),
          d * 16 - const Offset(8, 0),
          ink: PondColors.dash,
          width: 3,
          seed: (a * 10).round().abs() + 1,
        );
      }
    }),
  );
}

void _controller(Canvas c) {
  final body = Path.combine(
    PathOperation.union,
    Pen.rrect(const Rect.fromLTWH(-22, -12, 44, 20), 9),
    Path.combine(PathOperation.union, Pen.circle(const Offset(-14, 6), 9), Pen.circle(const Offset(14, 6), 9)),
  );
  Pen.shape(c, body, fill: Ink.white, solid: true, hatch: Ink.grid, seed: 5);
  // D-pad.
  Pen.line(c, const Offset(-19, -2), const Offset(-9, -2), ink: PondColors.blue, width: 4);
  Pen.line(c, const Offset(-14, -7), const Offset(-14, 3), ink: PondColors.blue, width: 4);
  for (final (o, col) in [
    (const Offset(14, -7), PondColors.yellow),
    (const Offset(19, -2), PondColors.coral),
    (const Offset(14, 3), PondColors.mint),
    (const Offset(9, -2), PondColors.blue),
  ]) {
    Pen.dot(c, o, 2.6, col);
  }
  Pen.line(c, const Offset(-4, -5), const Offset(-1, -5), ink: Ink.navySoft, width: 1.6);
  Pen.line(c, const Offset(2, -5), const Offset(5, -5), ink: Ink.navySoft, width: 1.6);
}

void _gift(Canvas c) {
  Pen.shape(
    c,
    Pen.rrect(const Rect.fromLTWH(-16, -6, 32, 24), 3),
    fill: PondColors.yellow,
    solid: true,
    hatch: PondColors.gold,
    seed: 6,
  );
  Pen.shape(
    c,
    Pen.rrect(const Rect.fromLTWH(-19, -13, 38, 9), 3),
    fill: PondColors.yellow,
    solid: true,
    hatch: PondColors.gold,
    seed: 7,
  );
  c.drawRect(const Rect.fromLTWH(-3.5, -13, 7, 31), Pen.fillPaint(PondColors.coral));
  Pen.stroke(c, Pen.rrect(const Rect.fromLTWH(-3.5, -13, 7, 31), 1), width: 1.6, seed: 8);
  for (final s in [-1.0, 1.0]) {
    final loop = Path()
      ..moveTo(0, -13)
      ..cubicTo(s * 4, -26, s * 16, -24, s * 12, -15)
      ..quadraticBezierTo(s * 8, -12, 0, -13)
      ..close();
    Pen.shape(c, loop, fill: PondColors.coral, solid: true, seed: s > 0 ? 9 : 10, width: 1.8);
  }
  Pen.dot(c, const Offset(0, -13), 3, Ink.shade(PondColors.coral, 0.15));
}
