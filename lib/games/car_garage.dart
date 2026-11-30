import 'common.dart';
import 'sort_scene.dart';

const _garageColors = [Crayon.red, Crayon.blue, Crayon.yellow, Crayon.green];

/// Kinds: colour index (0-3), plus 4 for a little truck instead of a car.
void _vehicle(Canvas c, int kind) {
  final color = _garageColors[kind % 4].color;
  final truck = kind >= 4;
  final body = truck
      ? Pen.poly(const [
          Offset(-26, 6),
          Offset(-26, -18),
          Offset(4, -18),
          Offset(4, -8),
          Offset(18, -8),
          Offset(26, -2),
          Offset(26, 6),
        ])
      : Pen.poly(const [
          Offset(-24, 6),
          Offset(-24, -4),
          Offset(-12, -6),
          Offset(-6, -16),
          Offset(10, -16),
          Offset(16, -6),
          Offset(24, -4),
          Offset(24, 6),
        ]);
  Pen.shape(c, body, fill: color, solid: true, hatch: Ink.shade(color, 0.18), seed: kind + 2);
  Pen.shape(
    c,
    Pen.rrect(truck ? const Rect.fromLTWH(8, -6, 9, 7) : const Rect.fromLTWH(-4, -13, 10, 7), 1),
    fill: Ink.sky,
    solid: true,
    width: 1.4,
  );
  for (final dx in [-13.0, 13.0]) {
    Pen.shape(c, Pen.circle(Offset(dx, 7), 6), fill: Ink.pencil, solid: true, width: 1.6, seed: 3);
    Pen.dot(c, Offset(dx, 7), 2, Ink.white);
  }
}

/// Drag each car into the garage with the same colour door.
class CarGarageScene extends SortScene {
  CarGarageScene(super.cfg);

  @override
  int get binCount => 4;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(50 + bin * 87.0, 500), width: 80, height: 110);

  @override
  int binOf(int kind) => kind % 4;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 160, 310, 370);

  @override
  List<int> nextBatch() {
    final colors = ([0, 1, 2, 3]..shuffle(rng)).take(ctx.simple ? 3 : 4);
    return [for (final col in colors) col + (rng.nextBool() ? 4 : 0)];
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.5);
    _vehicle(c, kind);
  }

  @override
  String wrongText(int bin) => tr.gameWrongColor;

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    // Road with dashes.
    c.drawRect(const Rect.fromLTWH(0, 380, 360, 50), Pen.fillPaint(Ink.tint(Ink.pencil, 0.7)));
    for (var x = 10.0; x < 360; x += 50) {
      c.drawRect(Rect.fromLTWH(x, 402, 26, 6), Pen.fillPaint(Ink.white));
    }
    Pen.text(c, tr.gameParkCars, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 4; b++) {
      paintBin(c, b, bounce, glow, 'garage-$b', (c) {
        final col = _garageColors[b].color;
        final house = Pen.poly(const [
          Offset(-40, 54),
          Offset(-40, -20),
          Offset(0, -54),
          Offset(40, -20),
          Offset(40, 54),
        ]);
        Pen.shape(c, house, fill: Ink.cream, solid: true, seed: b + 2);
        Pen.shape(
          c,
          Pen.rrect(const Rect.fromLTWH(-28, -6, 56, 60), 4),
          fill: col,
          solid: true,
          hatch: Ink.shade(col, 0.2),
          seed: b + 4,
        );
        for (final y in [8.0, 22.0, 36.0]) {
          Pen.line(c, Offset(-26, y), Offset(26, y), ink: Ink.shade(col, 0.35), width: 1.6);
        }
      });
    }
  }

  @override
  String get progressText => tr.progParked(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'garage-icon', s.center(Offset.zero), (c) => _vehicle(c, 0), scale: s.width / 56);
}

final carGarageGame = GameDefinition(
  gameId: 'car_garage',
  name: (l) => l.gameGarageName,
  objective: (l) => l.gameGarageGoal,
  instructions: (l) => l.gameGarageHowTo,
  interactionType: Interaction.drag,
  accent: Ink.blue,
  assetManifest: const ['toy-car', 'truck', 'garage', 'road'],
  create: CarGarageScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.sand);
    for (var i = 0; i < 3; i++) {
      Thumb.put(c, s, 0.2 + i * 0.3, 0.55, (c) => _vehicle(c, i), scale: 1.1);
    }
  },
);
