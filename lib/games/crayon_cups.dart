import 'common.dart';
import 'sort_scene.dart';

const _cups = [Crayon.red, Crayon.yellow, Crayon.blue];

/// Kinds: colour (0-2) * 3 + thing (crayon, ball, paint splat).
void _thing(Canvas c, int kind) {
  final color = _cups[kind ~/ 3].color;
  switch (kind % 3) {
    case 0:
      Things.crayon(c, color);
    case 1:
      Things.ball(c, color);
    default:
      c.scale(0.8);
      Learn.splat(c, color, seed: kind);
  }
}

/// Drag each crayon, ball and paint splat into the pot of the same colour.
class CrayonCupsScene extends SortScene {
  CrayonCupsScene(super.cfg);

  @override
  int get binCount => 3;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(66 + bin * 114.0, 500), width: 96, height: 110);

  @override
  int binOf(int kind) => kind ~/ 3;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 380);

  @override
  List<int> nextBatch() {
    final kinds = [for (var cup = 0; cup < 3; cup++) cup * 3 + rng.nextInt(3)];
    while (kinds.length < (ctx.simple ? 4 : 6)) {
      kinds.add(rng.nextInt(9));
    }
    return kinds..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.3);
    _thing(c, kind);
  }

  @override
  String wrongText(int bin) => tr.gameWrongColor;

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.shape(
      c,
      Pen.rrect(const Rect.fromLTWH(-10, 430, 380, 200), 4),
      fill: Ink.sand,
      solid: true,
      hatch: Ink.brown.withValues(alpha: 0.3),
      seed: 2,
    );
    Pen.text(c, tr.gameColorMatch, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 3; b++) {
      paintBin(c, b, bounce, glow, 'crayon-cup-$b', (c) {
        c.scale(1.35);
        Things.paintPot(c, _cups[b].color);
      });
    }
  }

  @override
  String get progressText => tr.progSorted(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'crayon-icon', s.center(Offset.zero), (c) => Things.crayon(c, Ink.coral), scale: s.width / 60);
}

final crayonCupsGame = GameDefinition(
  gameId: 'crayon_cups',
  name: (l) => l.gameCrayonCupsName,
  objective: (l) => l.gameCrayonCupsGoal,
  instructions: (l) => l.gameCrayonCupsHowTo,
  interactionType: Interaction.drag,
  accent: Ink.coral,
  assetManifest: const ['crayon', 'ball', 'splat', 'paint-pot'],
  create: CrayonCupsScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.sand);
    for (var b = 0; b < 3; b++) {
      Thumb.put(c, s, 0.2 + b * 0.3, 0.72, (c) => Things.paintPot(c, _cups[b].color), scale: 0.8);
    }
    Thumb.put(c, s, 0.5, 0.28, (c) => Things.crayon(c, _cups[2].color), scale: 0.9);
  },
);
