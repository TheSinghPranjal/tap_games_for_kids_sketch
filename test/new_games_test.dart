import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:tap_games_for_kids_sketch/core/engine/game_scene.dart';
import 'package:tap_games_for_kids_sketch/games/bubble_bath.dart';
import 'package:tap_games_for_kids_sketch/games/crayon_cups.dart';
import 'package:tap_games_for_kids_sketch/games/memory_match.dart';
import 'package:tap_games_for_kids_sketch/games/peekaboo_bunnies.dart';
import 'package:tap_games_for_kids_sketch/games/shadow_match.dart';
import 'package:tap_games_for_kids_sketch/games/shape_finder.dart';

/// Rule checks for the three game templates added in v1.1 (tap targets,
/// drag-into-place slots, picture quizzes) and the memory game.
void main() {
  (T, List<int>) start<T extends GameScene>(T scene, {int seed = 3, bool simple = false}) {
    final points = <int>[];
    final keys = <String>{};
    scene.attach(
      GameContext(
        rng: math.Random(seed),
        simple: simple,
        reducedMotion: false,
        onScore: (p, k) {
          if (!keys.add(k)) return false;
          points.add(p);
          return true;
        },
        onSfx: (_) {},
      ),
    );
    return (scene, points);
  }

  void drag(GameScene s, Offset from, Offset to) {
    expect(s.onDragStart(from), isTrue, reason: 'a piece should be under $from');
    s
      ..onDragMove(to)
      ..onDragEnd(to);
    for (var i = 0; i < 30; i++) {
      s.update(1 / 60);
    }
  }

  group('tap targets', () {
    test('each bubble scores once, golden ones score the bonus', () {
      final (s, points) = start(bubbleBathGame.create(bubbleBathGame.scoreConfig) as BubbleBathScene);
      s.update(0.5);
      final t = s.debugTargets.first;
      s.onTap(t.pos);
      expect(points, [t.golden ? bubbleBathGame.scoreConfig.bonus : bubbleBathGame.scoreConfig.base]);
      s.onTap(t.pos); // gone now: a second tap on the same spot scores nothing new
      expect(points.length, lessThanOrEqualTo(2));
      expect(s.hits, points.length);
    });

    test('empty taps never score', () {
      final (s, points) = start(bubbleBathGame.create(bubbleBathGame.scoreConfig) as BubbleBathScene);
      s.update(0.5);
      s.onTap(const Offset(-500, -500));
      expect(points, isEmpty);
    });

    test('a bunny still hiding in its burrow cannot be tapped', () {
      final (s, points) = start(peekabooBunniesGame.create(peekabooBunniesGame.scoreConfig) as PeekabooScene);
      final fresh = s.debugTargets.first..age = 0;
      s.onTap(fresh.pos);
      expect(points, isEmpty);
      fresh.age = 0.6; // fully peeking out
      s.onTap(fresh.pos);
      expect(points, hasLength(1));
    });
  });

  group('drag into place', () {
    test('wrong shadow sends the piece home; right ones score and finishing adds the bonus', () {
      final cfg = shadowMatchGame.scoreConfig;
      final (s, points) = start(shadowMatchGame.create(cfg) as ShadowMatchScene);
      s.update(0.5);
      final slots = {for (final slot in s.slots) slot.accepts!: slot.pos};
      final pieces = s.debugPieces;
      final (firstPos, firstKind) = pieces.first;
      final wrong = slots.entries.firstWhere((e) => e.key != firstKind).value;
      drag(s, firstPos, wrong);
      expect(points, isEmpty);
      expect(s.debugPieces.map((p) => p.$2), contains(firstKind), reason: 'the piece came back');

      for (final (pos, kind) in s.debugPieces) {
        drag(s, pos, slots[kind]!);
      }
      expect(points.where((p) => p == cfg.base), hasLength(pieces.length));
      expect(points.last, cfg.bonus);
      expect(s.rounds, 1);
    });

    test('sorting: a crayon goes in the cup of its colour only', () {
      final (s, points) = start(crayonCupsGame.create(crayonCupsGame.scoreConfig) as CrayonCupsScene);
      s.update(0.5);
      final (pos, kind) = s.debugItems.first;
      final wrongBin = (s.binOf(kind) + 1) % 3;
      drag(s, pos, s.binRect(wrongBin).center);
      expect(points, isEmpty);
      final (pos2, kind2) = s.debugItems.firstWhere((i) => i.$2 == kind);
      drag(s, pos2, s.binRect(s.binOf(kind2)).center);
      expect(points, [crayonCupsGame.scoreConfig.base]);
    });
  });

  group('learning quizzes', () {
    test('a wrong card gives nothing, the right one scores, five in a row add the bonus', () {
      final cfg = shapeFinderGame.scoreConfig;
      final (s, points) = start(shapeFinderGame.create(cfg) as ShapeFinderScene);
      s.update(1);
      final wrong = s.debugCards.firstWhere((c) => c.$1 != s.debugAnswer).$1;
      s.onTap(wrong);
      expect(points, isEmpty);
      for (var q = 0; q < 5; q++) {
        s.onTap(s.debugAnswer);
        for (var i = 0; i < 70; i++) {
          s.update(1 / 60); // next question appears
        }
      }
      expect(points.where((p) => p == cfg.base), hasLength(5));
      expect(points, contains(cfg.bonus));
      expect(s.right, 5);
    });

    test('tapping during the celebration does not score twice', () {
      final (s, points) = start(shapeFinderGame.create(shapeFinderGame.scoreConfig) as ShapeFinderScene);
      s.update(1);
      final answer = s.debugAnswer;
      s
        ..onTap(answer)
        ..onTap(answer);
      expect(points, hasLength(1));
    });
  });

  group('memory match', () {
    test('a matching pair scores; a mismatch flips back with no points', () {
      final cfg = memoryMatchGame.scoreConfig;
      final (s, points) = start(memoryMatchGame.create(cfg) as MemoryMatchScene, simple: true);
      final cards = s.debugCards;
      final first = cards.first;
      final mismatch = cards.firstWhere((c) => c.$2 != first.$2);
      s
        ..onTap(first.$1)
        ..onTap(mismatch.$1);
      expect(points, isEmpty);
      for (var i = 0; i < 90; i++) {
        s.update(1 / 60); // both turn back over
      }
      for (final kind in {for (final c in cards) c.$2}) {
        for (final c in cards.where((c) => c.$2 == kind)) {
          s.onTap(c.$1);
        }
      }
      expect(points.where((p) => p == cfg.base), hasLength(cards.length ~/ 2));
      expect(points.last, cfg.bonus, reason: 'clearing the board');
    });
  });
}
