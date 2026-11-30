import 'common.dart';
import 'sort_scene.dart';

/// Kinds: thing (0-4) * 2 + size (0 big, 1 small).
void _thing(Canvas c, int thing) => switch (thing) {
  0 => Things.ball(c, Ink.coral),
  1 => Nature.starShape(c, 20),
  2 => Props.apple(c),
  3 => Props.teddy(c),
  _ => Farm.duck(c),
};

/// Drag the big things into the big box and the little things into the little one.
class BigSmallScene extends SortScene {
  BigSmallScene(super.cfg);

  @override
  int get binCount => 2;

  @override
  Rect binRect(int bin) => bin == 0
      ? Rect.fromCenter(center: const Offset(110, 490), width: 170, height: 150)
      : Rect.fromCenter(center: const Offset(280, 515), width: 100, height: 100);

  @override
  int binOf(int kind) => kind % 2;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 360);

  @override
  List<int> nextBatch() {
    final things = ([0, 1, 2, 3, 4]..shuffle(rng)).take(ctx.simple ? 2 : 3).toList();
    // Each picked thing comes in both sizes, so the difference is easy to see.
    return [
      for (final t in things) ...[t * 2, t * 2 + 1],
    ]..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(kind.isEven ? 1.7 : 0.85);
    _thing(c, kind ~/ 2);
  }

  @override
  String wrongText(int bin) => bin == 0 ? tr.gameTooSmall : tr.gameTooBig;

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
    Pen.text(c, tr.gameBigSmall, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 2; b++) {
      paintBin(c, b, bounce, glow, 'size-box-$b', (c) {
        final r = binRect(b);
        final box = Rect.fromCenter(center: const Offset(0, 10), width: r.width, height: r.height - 20);
        Pen.shape(
          c,
          Pen.rrect(box, 8),
          fill: b == 0 ? Ink.purple : Ink.orange,
          solid: true,
          hatch: Ink.shade(b == 0 ? Ink.purple : Ink.orange, 0.2),
          seed: b + 2,
        );
        Pen.text(
          c,
          b == 0 ? tr.gameBig : tr.gameSmall,
          Offset(0, box.center.dy),
          size: b == 0 ? 30 : 18,
          color: Ink.white,
          maxWidth: box.width - 10,
        );
      });
    }
  }

  @override
  String get progressText => tr.progSorted(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'size-icon', s.center(Offset.zero), (c) => Things.ball(c, Ink.coral), scale: s.width / 50);
}

final bigSmallGame = GameDefinition(
  gameId: 'big_small',
  name: (l) => l.gameBigSmallName,
  objective: (l) => l.gameBigSmallGoal,
  instructions: (l) => l.gameBigSmallHowTo,
  interactionType: Interaction.drag,
  accent: Ink.purple,
  assetManifest: const ['ball', 'star', 'apple', 'teddy', 'duck', 'boxes'],
  create: BigSmallScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.purple);
    Thumb.put(c, s, 0.35, 0.55, (c) => Things.ball(c, Ink.coral), scale: 1.6);
    Thumb.put(c, s, 0.72, 0.65, (c) => Things.ball(c, Ink.coral), scale: 0.7);
  },
);
