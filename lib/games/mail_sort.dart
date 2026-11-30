import 'common.dart';
import 'sort_scene.dart';

const _boxShapes = [ShapeKind.circle, ShapeKind.square, ShapeKind.triangle];
const _boxColors = [Ink.coral, Ink.blue, Ink.mint];

/// Drag each letter to the mailbox with the same shape as its stamp.
class MailSortScene extends SortScene {
  MailSortScene(super.cfg);

  @override
  int get binCount => 3;

  @override
  Rect binRect(int bin) => Rect.fromCenter(center: Offset(66 + bin * 114.0, 480), width: 100, height: 120);

  /// Kinds: shape (0-2) * 3 + stamp colour (0-2).
  @override
  int binOf(int kind) => kind ~/ 3;

  @override
  Rect get pileArea => const Rect.fromLTRB(50, 150, 310, 350);

  @override
  List<int> nextBatch() {
    final kinds = [for (var b = 0; b < 3; b++) b * 3 + rng.nextInt(3)];
    while (kinds.length < (ctx.simple ? 3 : 5)) {
      kinds.add(rng.nextInt(9));
    }
    return kinds..shuffle(rng);
  }

  @override
  void drawItem(Canvas c, int kind) {
    c.scale(1.3);
    Things.envelope(c, _boxShapes[kind ~/ 3], Ink.bright[kind % 3 + 3]);
  }

  @override
  String wrongText(int bin) => tr.gameWrongShape;

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    groundBand(c, const Rect.fromLTWH(0, 520, 360, 100), Ink.tint(Ink.mint, 0.5), seed: 4);
    Pen.text(c, tr.gameMailTime, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  void paintBins(Canvas c, List<double> bounce, int? glow) {
    for (var b = 0; b < 3; b++) {
      paintBin(c, b, bounce, glow, 'mailbox-$b', (c) {
        c.scale(1.2);
        Things.mailbox(c, _boxShapes[b], _boxColors[b]);
      });
    }
  }

  @override
  String get progressText => tr.progLetters(sorted);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(
    c,
    'mail-icon',
    s.center(Offset.zero),
    (c) => Things.envelope(c, ShapeKind.star, Ink.coral),
    scale: s.width / 64,
  );
}

final mailSortGame = GameDefinition(
  gameId: 'mail_sort',
  name: (l) => l.gameMailName,
  objective: (l) => l.gameMailGoal,
  instructions: (l) => l.gameMailHowTo,
  interactionType: Interaction.drag,
  accent: Ink.coral,
  assetManifest: const ['envelope', 'mailbox', 'stamp-shapes'],
  create: MailSortScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.coral);
    Thumb.put(c, s, 0.3, 0.6, (c) => Things.mailbox(c, ShapeKind.circle, Ink.coral), scale: 0.75);
    Thumb.put(c, s, 0.7, 0.4, (c) => Things.envelope(c, ShapeKind.circle, Ink.yellow), rotation: -0.2);
  },
);
