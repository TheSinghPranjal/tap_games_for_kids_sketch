import 'package:flutter/foundation.dart' show visibleForTesting;

import 'common.dart';

/// A place a piece can be dropped into.
class Slot {
  Slot(this.pos, {this.accepts, this.radius = 40});
  final Offset pos;

  /// The piece kind that belongs here, or null for "any piece".
  final int? accepts;
  final double radius;

  /// Kind of the piece sitting here, once filled.
  int? filled;
  double bounce = 1;
  bool get isFilled => filled != null;
}

class Piece {
  Piece(this.id, this.kind, this.rest) : pos = rest;
  final String id;
  final int kind;
  final Offset rest;
  Offset pos;
  bool returning = false;
  double pop = 0;
}

/// Shared rules for "drag each piece into its place" games (shadows, jigsaw,
/// dress-up, toppings, planting): a correct drop snaps the piece in and scores
/// [ScoreConfig.base]; a wrong one sends it home with no penalty; filling
/// every slot scores [ScoreConfig.bonus] and a fresh round follows.
abstract class SlotScene extends GameScene {
  SlotScene(this.cfg);
  final ScoreConfig cfg;

  // ---- provided by each game ---------------------------------------------

  /// Slots and piece kinds for a new round. Pieces are laid out in [trayArea].
  (List<Slot>, List<int>) newRound(int round);

  Rect get trayArea;

  /// Fixed tray spot for the [index]-th of [count] pieces, or null to scatter
  /// them in [trayArea]. Big pieces (jigsaw, snowman) need a tidy layout.
  Offset? trayPosition(int index, int count) => null;

  /// Draws a piece around the origin.
  void drawPiece(Canvas c, int kind);

  /// Draws an empty slot (outline, shadow, hole...).
  void drawSlot(Canvas c, Slot slot);

  /// Draws a filled slot; by default the piece itself.
  void drawFilled(Canvas c, Slot slot) => drawPiece(c, slot.filled!);

  /// Drawn after the slots, under the pieces (e.g. the finished picture).
  void paintStage(Canvas c) {}

  /// Called when the last slot is filled.
  void onComplete() {}

  double get pieceScale => ctx.simple ? 1.15 : 1.0;

  /// Seconds the finished picture stays before the next round.
  double get celebrateFor => 1.8;

  // ---- state ----------------------------------------------------------------

  List<Slot> slots = [];
  final pieces = <Piece>[];
  Piece? _held;
  Offset _grab = Offset.zero;
  int placed = 0, rounds = 0;
  double _nextIn = 0;

  /// Seconds since the current round was completed, or null while playing.
  double? celebrating;

  @visibleForTesting
  List<(Offset, int)> get debugPieces => [
    for (final p in pieces)
      if (!p.returning) (p.pos, p.kind),
  ];

  @override
  void setup() => _startRound();

  void _startRound() {
    final (s, kinds) = newRound(rounds);
    slots = s;
    pieces.clear();
    celebrating = null;
    kinds.shuffle(rng);
    for (var i = 0; i < kinds.length; i++) {
      final at = trayPosition(i, kinds.length) ?? freeSpot(trayArea, pieces.map((p) => p.rest), 62);
      pieces.add(Piece(newId('piece'), kinds[i], at)..pop = -i * 0.1);
    }
  }

  @override
  void tick(double dt) {
    for (final s in slots) {
      s.bounce = (s.bounce + dt * 3).clamp(0, 1);
    }
    for (final p in pieces) {
      p.pop = (p.pop + dt * 4).clamp(-1, 1);
    }
    final c = celebrating;
    if (c != null) {
      celebrating = c + dt;
      if (!ended) {
        _nextIn -= dt;
        if (_nextIn <= 0) _startRound();
      }
    }
  }

  Slot? _slotFor(Piece p) {
    Slot? best;
    var bestD = double.infinity;
    for (final s in slots) {
      final d = (s.pos - p.pos).distance;
      if (d < s.radius + 18 + ctx.hitPad && d < bestD) {
        best = s;
        bestD = d;
      }
    }
    return best;
  }

  bool _fits(Slot s, Piece p) => !s.isFilled && (s.accepts == null || s.accepts == p.kind);

  @override
  bool onDragStart(Offset p) {
    if (ended) return false;
    Piece? best;
    var bestD = 40 * pieceScale + ctx.hitPad;
    for (final piece in pieces) {
      final d = (piece.pos - p).distance;
      if (!piece.returning && piece.pop > 0.5 && d < bestD) {
        bestD = d;
        best = piece;
      }
    }
    if (best == null) return false;
    _held = best;
    _grab = best.pos - p;
    ctx.onSfx(Sfx.tap);
    return true;
  }

  @override
  void onDragMove(Offset p) => _held?.pos = p + _grab;

  @override
  void onDragEnd(Offset p) {
    final piece = _held;
    _held = null;
    if (piece == null) return;
    var slot = _slotFor(piece);
    // For "any slot" games, a drop near a filled slot still finds a free one.
    if (slot != null && !_fits(slot, piece) && slot.accepts == null) {
      slot = slots.where((s) => _fits(s, piece) && (s.pos - piece.pos).distance < s.radius * 2.2).firstOrNull;
    }
    if (slot == null || ended) return _sendBack(piece);
    if (!_fits(slot, piece)) {
      fx.floatText(slot.pos + const Offset(0, -40), tr.gameTryAnother);
      ctx.onSfx(Sfx.soft);
      return _sendBack(piece);
    }
    pieces.remove(piece);
    placed++;
    final s = slot..filled = piece.kind;
    score(cfg.base, piece.id, s.pos + const Offset(0, -30));
    ctx.onSfx(Sfx.collect);
    final kind = piece.kind, scale = pieceScale;
    s.filled = null; // shown by the flight until it lands
    fly(
      piece.pos,
      s.pos,
      0.22,
      (c, pos, t) => _paintPiece(c, pos, kind, scale),
      arc: -16,
      trail: false,
      onArrive: () {
        s
          ..filled = kind
          ..bounce = 0;
        fx.burst(s.pos, colors: const [Ink.yellow, Ink.white], count: 6);
      },
    );
    if (pieces.isEmpty) {
      rounds++;
      score(cfg.bonus, 'round-$rounds', const Offset(180, 240));
      ctx.onSfx(Sfx.cheer);
      fx.confetti(const Offset(180, 220));
      celebrating = 0;
      _nextIn = celebrateFor;
      onComplete();
    }
  }

  @override
  void cancelDrag() {
    final piece = _held;
    _held = null;
    if (piece != null) _sendBack(piece);
  }

  void _sendBack(Piece piece) {
    piece.returning = true;
    final kind = piece.kind, scale = pieceScale;
    fly(
      piece.pos,
      piece.rest,
      0.32,
      (c, pos, t) => _paintPiece(c, pos, kind, scale),
      arc: -24,
      trail: false,
      onArrive: () {
        piece
          ..pos = piece.rest
          ..returning = false;
      },
    );
  }

  void _paintPiece(Canvas c, Offset at, int kind, double scale) =>
      sprite(c, '$runtimeType-piece-$kind', at, (c) => drawPiece(c, kind), scale: scale);

  @override
  void paint(Canvas c) {
    final held = _held;
    for (final s in slots) {
      final glow = held != null && _fits(s, held);
      if (glow) c.drawCircle(s.pos, s.radius + 6, Pen.fillPaint(Ink.yellow.withValues(alpha: 0.3)));
      if (s.isFilled) {
        final (sx, sy) = squash(s.bounce, 0.14);
        sprite(c, '$runtimeType-filled-${s.filled}-${s.accepts}', s.pos, (c) => drawFilled(c, s), sx: sx, sy: sy);
      } else {
        sprite(c, '$runtimeType-slot-${s.accepts}-${s.radius}', s.pos, (c) => drawSlot(c, s));
      }
    }
    paintStage(c);
    for (final p in pieces) {
      if (p.returning || identical(p, held) || p.pop <= 0) continue;
      _paintPiece(c, p.pos, p.kind, pieceScale * Flight.ease(p.pop.clamp(0, 1)));
    }
    if (held != null) _paintPiece(c, held.pos, held.kind, pieceScale * 1.12);
  }
}
