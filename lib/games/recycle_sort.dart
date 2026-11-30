import 'common.dart';
import 'sort_scene.dart';

const _binColors = [Ink.blue, Ink.yellow, Ink.mint];

/// Kinds 0-1 paper, 2-3 plastic, 4-5 glass.
void _thing(Canvas c, int kind) => switch (kind) {
  0 => Things.newspaper(c),
  1 => Things.cardboard(c),
  2 => Things.bottle(c, Ink.sky),
  3 => Things.plasticCup(c),
  4 => Things.jar(c),
  _ => Things.bottle(c, Ink.mint, glass: true),
};

void _icon(Canvas c, int bin) => switch (bin) {
  0 => Things.newspaper(c),
  1 => Things.bottle(c, Ink.sky),
  _ => Things.jar(c),
};

/// Drag paper, plastic and glass into the matching recycling bin.
class RecycleScene extends SortScene {
  RecycleScene(super.cfg);

  @override
  int get binCount => 3;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(66 + bin * 114.0, 500), width: 100, height: 120);

  @override
  int binOf(int kind) => kind ~/ 2;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 370);

  @override
  List<int> nextBatch() {
    final kinds = [for (var b = 0; b < 3; b++) b * 2 + rng.nextInt(2)];
    while (kinds.length < (ctx.simple ? 4 : 5)) {
      kinds.add(rng.nextInt(6));
    }
    return kinds..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.3);
    _thing(c, kind);
  }

  @override
  String wrongText(int bin) => tr.gameNotInHere;

  @override
  void paintBackground(Canvas c) {
    Thumb.paper(c, GameScene.world, wash: Ink.mint);
    groundBand(c, const Rect.fromLTWH(0, 430, 360, 200), Ink.tint(Ink.mint, 0.5), seed: 5);
    Pen.text(c, tr.gameRecycle, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 3; b++) {
      paintBin(c, b, bounce, glow, 'recycle-bin-$b', (c) {
        final col = _binColors[b];
        final body = Pen.poly(const [Offset(-42, -40), Offset(42, -40), Offset(36, 56), Offset(-36, 56)]);
        Pen.shape(c, body, fill: col, solid: true, hatch: Ink.shade(col, 0.2), seed: b + 3);
        Pen.shape(
          c,
          Pen.rrect(const Rect.fromLTWH(-48, -52, 96, 16), 6),
          fill: Ink.shade(col, 0.12),
          solid: true,
          seed: b + 5,
        );
        Pen.shape(c, Pen.circle(const Offset(0, 10), 26), fill: Ink.white, solid: true, width: 1.6);
        c.save();
        c.translate(0, 10);
        c.scale(0.75);
        _icon(c, b);
        c.restore();
      });
    }
  }

  @override
  String get progressText => tr.progSorted(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'recycle-icon', s.center(Offset.zero), (c) => Things.bottle(c, Ink.sky), scale: s.width / 64);
}

final recycleSortGame = GameDefinition(
  gameId: 'recycle_sort',
  name: (l) => l.gameRecycleName,
  objective: (l) => l.gameRecycleGoal,
  instructions: (l) => l.gameRecycleHowTo,
  interactionType: Interaction.drag,
  accent: Ink.mint,
  assetManifest: const ['newspaper', 'box', 'bottle', 'cup', 'jar', 'recycling-bin'],
  create: RecycleScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.mint);
    Thumb.put(c, s, 0.22, 0.55, Things.newspaper);
    Thumb.put(c, s, 0.5, 0.5, (c) => Things.bottle(c, Ink.sky));
    Thumb.put(c, s, 0.78, 0.55, Things.jar);
  },
);
