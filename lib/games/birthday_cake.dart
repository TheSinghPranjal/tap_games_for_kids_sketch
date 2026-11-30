import 'common.dart';
import 'slot_scene.dart';

const _candleColors = [Ink.coral, Ink.blue, Ink.yellow, Ink.mint, Ink.purple];

/// Drag candles onto the birthday cake; fill it up to light them all.
class BirthdayCakeScene extends SlotScene {
  BirthdayCakeScene(super.cfg);

  static const _cake = Offset(180, 330);

  @override
  (List<Slot>, List<int>) newRound(int round) {
    final n = ctx.simple ? 3 : 5;
    final slots = [for (var i = 0; i < n; i++) Slot(_cake + Offset((i - (n - 1) / 2) * 44, -48), radius: 20)];
    return (slots, [for (var i = 0; i < n; i++) i % _candleColors.length]);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(40, 470, 320, 570);

  @override
  void drawPiece(Canvas c, int kind) {
    c.scale(1.4);
    Things.candle(c, _candleColors[kind], lit: false);
  }

  @override
  void drawFilled(Canvas c, Slot slot) {
    c.translate(0, -8);
    c.scale(1.4);
    Things.candle(c, _candleColors[slot.filled!]);
  }

  @override
  void drawSlot(Canvas c, Slot slot) =>
      Pen.shape(c, Pen.oval(Offset.zero, 9, 4), fill: Ink.pink, solid: true, width: 1.2, doubleLine: false);

  @override
  void onComplete() => fx.hearts(_cake + const Offset(0, -120), count: 5, color: Ink.pink);

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    // Party bunting.
    for (var i = 0; i < 9; i++) {
      final x = 20 + i * 40.0;
      Pen.shape(
        c,
        Pen.poly([Offset(x - 12, 126), Offset(x + 12, 126), Offset(x, 150)]),
        fill: Ink.bright[i % 7],
        solid: true,
        width: 1.6,
        doubleLine: false,
        seed: i,
      );
    }
    Pen.stroke(
      c,
      Path()
        ..moveTo(0, 126)
        ..lineTo(360, 126),
      width: 1.8,
    );
    c.save();
    c.translate(_cake.dx, _cake.dy);
    Things.cake(c);
    c.restore();
    Pen.text(c, tr.gameCake, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progCakes(rounds);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'cake-icon', s.center(Offset.zero), (c) => Things.candle(c, Ink.coral), scale: s.width / 50);
}

final birthdayCakeGame = GameDefinition(
  gameId: 'birthday_cake',
  name: (l) => l.gameCakeName,
  objective: (l) => l.gameCakeGoal,
  instructions: (l) => l.gameCakeHowTo,
  interactionType: Interaction.drag,
  accent: Ink.pink,
  assetManifest: const ['cake', 'candles', 'bunting'],
  create: BirthdayCakeScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.pink);
    Thumb.put(c, s, 0.5, 0.7, Things.cake, scale: 0.32);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.38 + i * 0.12, 0.42, (c) => Things.candle(c, _candleColors[i]), scale: 0.8);
    }
  },
);
