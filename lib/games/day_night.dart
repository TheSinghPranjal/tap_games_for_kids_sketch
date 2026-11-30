import 'common.dart';
import 'sort_scene.dart';

/// Kinds 0-3 belong to the day, 4-7 to the night.
void _thing(Canvas c, int kind) => switch (kind) {
  0 => Nature.sun(c, 20),
  1 => Critters.bee(c),
  2 => Critters.butterfly(c, Ink.pink, 0.5),
  3 => Nature.rainbow(c, 26),
  4 => Nature.moon(c, 20),
  5 => Nature.starShape(c, 20),
  6 => Critters.owl(c, Ink.purple),
  _ => () {
    c.scale(2.2);
    Critters.firefly(c);
  }(),
};

/// Drag each picture to the daytime sky or the night-time sky.
class DayNightScene extends SortScene {
  DayNightScene(super.cfg);

  @override
  int get binCount => 2;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(95 + bin * 170.0, 495), width: 150, height: 140);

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
    c.scale(1.25);
    _thing(c, kind);
  }

  @override
  String wrongText(int bin) => bin == 0 ? tr.gameThatsNight : tr.gameThatsDay;

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.text(c, tr.gameDayNight, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 2; b++) {
      paintBin(c, b, bounce, glow, 'sky-$b', (c) {
        final box = Rect.fromCenter(center: Offset.zero, width: 150, height: 140);
        Pen.shape(c, Pen.rrect(box, 20), fill: b == 0 ? Ink.tint(Ink.sky, 0.7) : Ink.night, solid: true, seed: b + 2);
        c.save();
        c.translate(0, 34);
        Nature.hill(c, 150, 40, color: b == 0 ? Ink.mint : Ink.shade(Ink.mint, 0.5), seed: b);
        c.restore();
        if (b == 1) {
          for (final o in const [Offset(-50, -40), Offset(40, -50), Offset(52, -10), Offset(-30, -4)]) {
            Pen.twinkle(c, o, 4, Ink.yellow);
          }
        } else {
          c.save();
          c.translate(-40, -30);
          Nature.cloud(c, 50);
          c.restore();
        }
      });
    }
  }

  @override
  String get progressText => tr.progSorted(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) =>
      sprite(c, 'daynight-icon', s.center(Offset.zero), (c) => Nature.moon(c, 16), scale: s.width / 44);
}

final dayNightGame = GameDefinition(
  gameId: 'day_night',
  name: (l) => l.gameDayNightName,
  objective: (l) => l.gameDayNightGoal,
  instructions: (l) => l.gameDayNightHowTo,
  interactionType: Interaction.drag,
  accent: Ink.night,
  assetManifest: const ['sun', 'moon', 'bee', 'owl', 'firefly', 'rainbow'],
  create: DayNightScene.new,
  thumbnail: (c, s) {
    c.drawRect(Rect.fromLTWH(0, 0, s.width / 2, s.height), Pen.fillPaint(Ink.tint(Ink.sky, 0.6)));
    c.drawRect(Rect.fromLTWH(s.width / 2, 0, s.width / 2, s.height), Pen.fillPaint(Ink.night));
    Thumb.put(c, s, 0.25, 0.5, (c) => Nature.sun(c, 22));
    Thumb.put(c, s, 0.75, 0.5, (c) => Nature.moon(c, 22));
  },
);
