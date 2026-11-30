import 'common.dart';
import 'sort_scene.dart';

/// Kinds 0-3 summer things, 4-7 winter things.
void _thing(Canvas c, int kind) => switch (kind) {
  0 => Things.sunHat(c),
  1 => Things.sunglasses(c),
  2 => Things.beachBall(c),
  3 => Things.watermelon(c),
  4 => Things.mitten(c, Ink.coral),
  5 => Things.scarf(c, Ink.blue),
  6 => Things.beanie(c, Ink.purple),
  _ => Nature.snowflake(c, 20, color: Ink.blue),
};

/// Drag each thing to the sunny summer side or the snowy winter side.
class SummerWinterScene extends SortScene {
  SummerWinterScene(super.cfg);

  @override
  int get binCount => 2;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(95 + bin * 170.0, 500), width: 150, height: 130);

  @override
  int binOf(int kind) => kind ~/ 4;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 360);

  @override
  List<int> nextBatch() {
    final kinds = [rng.nextInt(4), 4 + rng.nextInt(4)];
    while (kinds.length < (ctx.simple ? 3 : 5)) {
      kinds.add(rng.nextInt(8));
    }
    return kinds..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.3);
    _thing(c, kind);
  }

  @override
  String wrongText(int bin) => bin == 0 ? tr.gameTooWarm : tr.gameTooCold;

  @override
  void paintBackground(Canvas c) {
    c.drawRect(const Rect.fromLTWH(0, 0, 180, 620), Pen.fillPaint(Ink.tint(Ink.yellow, 0.35)));
    c.drawRect(const Rect.fromLTWH(180, 0, 180, 620), Pen.fillPaint(Ink.tint(Ink.sky, 0.4)));
    Paper.gridOverlay(c, GameScene.worldRect, alpha: 0.3);
    Pen.text(c, tr.gameSummerWinter, const Offset(180, 70), size: 26, maxWidth: 330);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 2; b++) {
      paintBin(c, b, bounce, glow, 'season-$b', (c) {
        Pen.shape(
          c,
          Pen.rrect(Rect.fromCenter(center: const Offset(0, 14), width: 150, height: 100), 16),
          fill: b == 0 ? Ink.sand : Ink.white,
          solid: true,
          hatch: b == 0 ? Ink.gold : Ink.sky,
          seed: b + 3,
        );
        c.save();
        c.translate(0, -34);
        b == 0 ? Nature.sun(c, 22) : Nature.snowflake(c, 24, color: Ink.blue);
        c.restore();
        Pen.text(c, b == 0 ? tr.gameSummer : tr.gameWinter, const Offset(0, 30), size: 20, maxWidth: 130);
      });
    }
  }

  @override
  String get progressText => tr.progSorted(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'season-icon', s.center(Offset.zero), (c) => Nature.sun(c, 16), scale: s.width / 50);
}

final summerWinterGame = GameDefinition(
  gameId: 'summer_winter',
  name: (l) => l.gameSeasonsName,
  objective: (l) => l.gameSeasonsGoal,
  instructions: (l) => l.gameSeasonsHowTo,
  interactionType: Interaction.drag,
  accent: Ink.yellow,
  assetManifest: const ['sun-hat', 'sunglasses', 'beach-ball', 'watermelon', 'mitten', 'scarf', 'beanie'],
  create: SummerWinterScene.new,
  thumbnail: (c, s) {
    c.drawRect(Rect.fromLTWH(0, 0, s.width / 2, s.height), Pen.fillPaint(Ink.tint(Ink.yellow, 0.4)));
    c.drawRect(Rect.fromLTWH(s.width / 2, 0, s.width / 2, s.height), Pen.fillPaint(Ink.tint(Ink.sky)));
    Thumb.put(c, s, 0.25, 0.5, Things.sunHat);
    Thumb.put(c, s, 0.75, 0.5, (c) => Things.mitten(c, Ink.coral));
  },
);
