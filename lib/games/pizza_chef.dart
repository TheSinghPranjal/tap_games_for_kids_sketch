import 'dart:math' as math;

import 'common.dart';
import 'slot_scene.dart';

/// Drag the toppings onto the pizza until every spot is filled.
class PizzaChefScene extends SlotScene {
  PizzaChefScene(super.cfg);

  static const _pizza = Offset(180, 270);

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final n = ctx.simple ? 5 : 7;
    final slots = [
      Slot(_pizza, radius: 22),
      for (var i = 0; i < n - 1; i++)
        Slot(
          _pizza + Offset(math.cos(i / (n - 1) * math.pi * 2) * 70, math.sin(i / (n - 1) * math.pi * 2) * 70),
          radius: 22,
        ),
    ];
    return (slots, [for (var i = 0; i < n; i++) rng.nextInt(5)]);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(40, 450, 320, 570);

  @override
  void drawPiece(Canvas c, int kind) {
    c.scale(1.3);
    Things.topping(c, kind);
  }

  @override
  void drawSlot(Canvas c, Slot slot) =>
      Pen.stroke(c, Pen.circle(Offset.zero, 14), ink: Ink.white.withValues(alpha: 0.8), width: 2);

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    for (var y = 0.0; y < 620; y += 40) {
      for (var x = (y ~/ 40).isEven ? 0.0 : 40.0; x < 360; x += 80) {
        c.drawRect(Rect.fromLTWH(x, y, 40, 40), Pen.fillPaint(Ink.tint(Ink.coral, 0.12)));
      }
    }
    Pen.shape(c, Pen.circle(_pizza, 150), fill: Ink.tint(Ink.brown, 0.4), solid: true, hatch: Ink.brown, seed: 4);
    c.save();
    c.translate(_pizza.dx, _pizza.dy);
    Things.pizza(c, 130);
    c.restore();
    Pen.text(c, tr.gamePizza, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progPizzas(rounds);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'pizza-icon', s.center(Offset.zero), (c) => Things.pizza(c, 18), scale: s.width / 44);
}

final pizzaChefGame = GameDefinition(
  gameId: 'pizza_chef',
  name: (l) => l.gamePizzaName,
  objective: (l) => l.gamePizzaGoal,
  instructions: (l) => l.gamePizzaHowTo,
  interactionType: Interaction.drag,
  accent: Ink.orange,
  assetManifest: const ['pizza', 'pepperoni', 'mushroom', 'olive', 'pepper', 'basil'],
  create: PizzaChefScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.coral);
    Thumb.put(c, s, 0.5, 0.55, (c) => Things.pizza(c, 50));
    for (var i = 0; i < 4; i++) {
      Thumb.put(c, s, 0.42 + (i % 2) * 0.16, 0.42 + (i ~/ 2) * 0.24, (c) => Things.topping(c, i), scale: 0.7);
    }
  },
);
