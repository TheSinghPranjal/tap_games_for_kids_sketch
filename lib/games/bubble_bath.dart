import 'common.dart';
import 'target_scene.dart';

const _tints = [Ink.sky, Ink.pink, Ink.mint, Ink.purple, Ink.yellow];

/// Bubbles rise out of a bubble bath; a rubber duck sometimes rides one.
class BubbleBathScene extends TargetScene {
  BubbleBathScene(super.cfg);

  @override
  Target spawnTarget() {
    final golden = rng.nextDouble() < 0.12;
    final r = golden ? 34.0 : rand(22, 34);
    return Target(
      id: newId('bubble'),
      kind: golden ? -1 : rng.nextInt(_tints.length),
      pos: Offset(rand(40, 320), 500),
      vel: Offset(0, -rand(40, 70) * ctx.speed),
      sway: 22,
      radius: r,
      golden: golden,
    );
  }

  @override
  void drawTarget(Canvas c, Target t) => drawSprite(c, t, 'bubble-${t.kind}-${t.radius.round()}', (c) {
    Things.bubble(c, t.radius, tint: t.golden ? Ink.gold : _tints[t.kind]);
    if (t.golden) {
      c.scale(0.7);
      Farm.duck(c);
    }
  });

  @override
  void onHit(Target t) {
    ctx.onSfx(t.golden ? Sfx.bonus : Sfx.pop);
    fx
      ..splash(t.pos, color: Ink.sky)
      ..burst(t.pos, colors: const [Ink.white, Ink.sky], count: 6);
    if (t.golden) fx.hearts(t.pos);
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    // Tiled bathroom wall.
    for (var y = 0.0; y < 520; y += 44) {
      for (var x = (y ~/ 44).isEven ? 0.0 : -22.0; x < 360; x += 44) {
        c.drawRect(Rect.fromLTWH(x + 2, y + 2, 40, 40), Pen.fillPaint(Ink.tint(Ink.sky, 0.12)));
      }
    }
    c.save();
    c.translate(180, 540);
    Things.bathtub(c);
    c.restore();
  }

  @override
  String get progressText => tr.progPopped(hits);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'bubble-icon', s.center(Offset.zero), (c) => Things.bubble(c, 18), scale: s.width / 44);
}

final bubbleBathGame = GameDefinition(
  gameId: 'bubble_bath',
  name: (l) => l.gameBubbleBathName,
  objective: (l) => l.gameBubbleBathGoal,
  instructions: (l) => l.gameBubbleBathHowTo,
  interactionType: Interaction.tap,
  accent: Ink.sky,
  assetManifest: const ['bubble', 'bathtub', 'rubber-duck'],
  create: BubbleBathScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s);
    Thumb.put(c, s, 0.5, 1.02, Things.bathtub, scale: 0.5);
    Thumb.put(c, s, 0.25, 0.42, (c) => Things.bubble(c, 26, tint: Ink.pink));
    Thumb.put(c, s, 0.55, 0.3, (c) => Things.bubble(c, 20));
    Thumb.put(c, s, 0.8, 0.45, (c) {
      Things.bubble(c, 28, tint: Ink.gold);
      c.scale(0.6);
      Farm.duck(c);
    });
  },
);
