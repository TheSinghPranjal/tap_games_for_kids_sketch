import 'dart:math' as math;

import 'common.dart';
import 'slot_scene.dart';

const _board = Rect.fromLTWH(70, 130, 220, 220);

/// The finished pictures, drawn into [_board] coordinates.
void _picture(Canvas c, int pic) {
  c.save();
  c.clipRect(_board);
  c.drawRect(_board, Pen.fillPaint(Ink.tint(pic == 3 ? Ink.night : Ink.sky, pic == 3 ? 1 : 0.55)));
  final mid = _board.center;
  void at(Offset o, void Function(Canvas c) f, [double s = 1]) {
    c.save();
    c.translate(o.dx, o.dy);
    c.scale(s);
    f(c);
    c.restore();
  }

  switch (pic) {
    case 0: // frog on a lily pad
      waterBody(c, Path()..addRect(_board), seed: 2);
      at(mid + const Offset(0, 40), (c) => Nature.lilyPad(c, 60));
      at(mid + const Offset(0, 0), Critters.frog, 2.2);
      at(mid + const Offset(-70, -70), (c) => Nature.sun(c, 20));
    case 1: // flower garden
      c.drawRect(Rect.fromLTWH(_board.left, mid.dy + 30, _board.width, 80), Pen.fillPaint(Ink.mint));
      for (final (dx, col) in [(-60.0, Ink.coral), (0.0, Ink.yellow), (60.0, Ink.purple)]) {
        at(mid + Offset(dx, 40), (c) => Nature.stem(c, 60));
        at(mid + Offset(dx, -24), (c) => Nature.flower(c, col, r: 22));
      }
      at(mid + const Offset(60, -80), Critters.bee);
    case 2: // fish in the sea
      waterBody(c, Path()..addRect(_board), color: Ink.blue, seed: 4);
      at(mid + const Offset(-30, -30), (c) => Critters.fish(c, Ink.orange), 2);
      at(mid + const Offset(50, 50), (c) => Critters.fish(c, Ink.pink, seed: 2), 1.4);
      at(mid + const Offset(-60, 80), (c) => Nature.seaweed(c, 60));
    default: // night sky with a rocket
      for (var i = 0; i < 14; i++) {
        Pen.twinkle(c, mid + Offset(math.cos(i * 1.7) * 90, math.sin(i * 2.3) * 90), 4, Ink.yellow);
      }
      at(mid + const Offset(60, -60), (c) => Nature.moon(c, 26));
      at(mid + const Offset(-20, 20), Props.rocket, 1.6);
  }
  c.restore();
  Pen.stroke(c, Pen.rrect(_board, 4), width: 2.4);
}

/// Drag the puzzle pieces into place to finish the picture.
class JigsawScene extends SlotScene {
  JigsawScene(super.cfg);

  int _pic = 0;

  int get _cols => ctx.simple ? 2 : 3;

  /// Piece kinds encode picture, column count and cell: pic*100 + cols*10 + i,
  /// so cached piece sprites never mix up the 2x2 and 3x2 layouts.
  static int _kind(int pic, int cols, int i) => pic * 100 + cols * 10 + i;

  static Rect _cell(int kind) {
    final cols = kind ~/ 10 % 10, i = kind % 10;
    final w = _board.width / cols, h = _board.height / 2;
    return Rect.fromLTWH(_board.left + (i % cols) * w, _board.top + (i ~/ cols) * h, w, h);
  }

  @override
  (List<Slot>, List<int>) newRound(int round) {
    _pic = round % 4;
    final kinds = [for (var i = 0; i < _cols * 2; i++) _kind(_pic, _cols, i)];
    return ([for (final k in kinds) Slot(_cell(k).center, accepts: k, radius: 34)], kinds);
  }

  @override
  Rect get trayArea => const Rect.fromLTRB(40, 420, 320, 560);

  @override
  Offset? trayPosition(int index, int count) {
    final perRow = (count / 2).ceil();
    final cell = _cell(_kind(0, _cols, 0));
    final w = cell.width + 14;
    return Offset(180 + (index % perRow - (perRow - 1) / 2) * w, 430 + (index ~/ perRow) * (cell.height + 10));
  }

  @override
  void drawPiece(Canvas c, int kind) {
    final cell = _cell(kind);
    c.save();
    c.translate(-cell.center.dx, -cell.center.dy);
    c.clipRect(cell);
    _picture(c, kind ~/ 100);
    c.restore();
    Pen.stroke(c, Pen.rrect(Rect.fromCenter(center: Offset.zero, width: cell.width, height: cell.height), 3), width: 2);
  }

  @override
  void drawSlot(Canvas c, Slot slot) {
    final cell = _cell(slot.accepts!);
    c.drawRect(Rect.fromCenter(center: Offset.zero, width: cell.width, height: cell.height), Pen.fillPaint(Ink.white));
    Pen.stroke(
      c,
      Pen.rrect(Rect.fromCenter(center: Offset.zero, width: cell.width - 4, height: cell.height - 4), 3),
      ink: Ink.grid,
      width: 1.6,
    );
  }

  @override
  void paintStage(Canvas c) {
    // A faint ghost of the picture helps little ones see where pieces go.
    if (celebrating == null) {
      sprite(c, 'jigsaw-ghost-$_pic-$_cols', _board.center, (c) {
        c.translate(-_board.center.dx, -_board.center.dy);
        _picture(c, _pic);
      }, opacity: 0.18);
    }
  }

  @override
  void paintBackground(Canvas c) {
    Paper.graph(c, GameScene.worldRect);
    Pen.shape(
      c,
      Pen.rrect(_board.inflate(12), 10),
      fill: Ink.sand,
      solid: true,
      hatch: Ink.brown.withValues(alpha: 0.3),
      seed: 2,
    );
    Pen.text(c, tr.gameJigsaw, const Offset(180, 70), size: 28, maxWidth: 320);
  }

  @override
  String get progressText => tr.progPuzzles(rounds);

  @override
  void paintProgressIcon(Canvas c, Size s) => sprite(c, 'jigsaw-icon', s.center(Offset.zero), (c) {
    for (var i = 0; i < 4; i++) {
      Pen.shape(
        c,
        Pen.rrect(Rect.fromLTWH(-18 + (i % 2) * 18, -18 + (i ~/ 2) * 18, 16, 16), 2),
        fill: Ink.bright[i],
        solid: true,
        width: 1.4,
      );
    }
  }, scale: s.width / 44);
}

final jigsawGame = GameDefinition(
  gameId: 'jigsaw_fun',
  name: (l) => l.gameJigsawName,
  objective: (l) => l.gameJigsawGoal,
  instructions: (l) => l.gameJigsawHowTo,
  interactionType: Interaction.drag,
  accent: Ink.purple,
  scoreConfig: const ScoreConfig(bonus: 10),
  assetManifest: const ['puzzle-pictures', 'board'],
  create: JigsawScene.new,
  thumbnail: (c, s) {
    Thumb.paper(c, s, wash: Ink.purple);
    Thumb.put(c, s, 0.5, 0.5, (c) {
      c.translate(-_board.center.dx, -_board.center.dy);
      _picture(c, 0);
    }, scale: 0.42);
  },
);
