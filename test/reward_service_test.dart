import 'package:flutter_test/flutter_test.dart';
import 'package:tap_games_for_kids_sketch/core/rewards/reward_service.dart';
import 'package:tap_games_for_kids_sketch/core/rewards/reward_store.dart';

void main() {
  late MemoryRewardStore store;
  late DateTime now;
  late Set<String> disabled;
  var premium = false;

  RewardService make() => RewardService(
    store: store,
    clock: () => now,
    isGameEnabled: (id) => !disabled.contains(id),
    isPremium: () => premium,
  );

  var req = 0;
  String nextReq() => 'req-${req++}';

  Future<GameRound> start(RewardService s, String game) async {
    final r = await s.startGame(game, requestId: nextReq());
    expect(r.status, StartStatus.started);
    return r.round!;
  }

  /// Starts and finishes a full one-minute round, which uses up a daily play.
  Future<GameRound> play(RewardService s, String game) async {
    final r = await start(s, game);
    await s.completeGame(game, r.roundId, 0, playedSeconds: 60);
    return r;
  }

  setUp(() async {
    store = MemoryRewardStore();
    now = DateTime(2026, 10, 28, 10);
    disabled = {};
    premium = false;
  });

  group('Rule A: score to gem conversion', () {
    test('floor(score / 20)', () {
      const expected = {0: 0, 19: 0, 20: 1, 23: 1, 39: 1, 40: 2, 43: 2, 59: 2, 60: 3, 80: 4, 100: 5, 119: 5, 200: 10};
      expected.forEach((score, gems) => expect(RewardRules.gemsForScore(score), gems, reason: 'score $score'));
    });

    for (final entry in {19: 0, 20: 1, 39: 1, 40: 2, 60: 3}.entries) {
      test('a round scoring ${entry.key} earns ${entry.value} gems', () async {
        final s = make();
        await s.init();
        final r = await start(s, 'pond');
        var left = entry.key, i = 0;
        while (left > 0) {
          final p = left >= 7 ? 7 : left;
          await s.awardScore('pond', r.roundId, p, eventId: 'e${i++}');
          left -= p;
        }
        final sum = await s.completeGame('pond', r.roundId, entry.key, playedSeconds: 60);
        expect(sum!.score, entry.key);
        expect(sum.gemsEarned, entry.value);
        expect(s.getGemBalance(), entry.value);
      });
    }
  });

  group('Rule B: milestones', () {
    test('19 -> 23 awards exactly one gem', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      final a = await s.awardScore('pond', r.roundId, 19, eventId: 'a');
      expect(a.gemsAwarded, 0);
      final b = await s.awardScore('pond', r.roundId, 4, eventId: 'b');
      expect(b.gemsAwarded, 1);
      expect(s.getGemBalance(), 1);
    });

    test('one event crossing several milestones awards all of them', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 15, eventId: 'a');
      final b = await s.awardScore('pond', r.roundId, 47, eventId: 'b'); // 15 -> 62
      expect(b.gemsAwarded, 3);
      expect(b.roundGems, 3);
      expect(s.getGemBalance(), 3);
    });

    test('duplicate score events are ignored', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 20, eventId: 'fish-1');
      final dup = await s.awardScore('pond', r.roundId, 20, eventId: 'fish-1');
      expect(dup.accepted, isFalse);
      expect(s.round(r.roundId)!.score, 20);
      expect(s.getGemBalance(), 1);
    });

    test('invalid point values are rejected', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      expect((await s.awardScore('pond', r.roundId, 0, eventId: 'a')).accepted, isFalse);
      expect((await s.awardScore('pond', r.roundId, -5, eventId: 'b')).accepted, isFalse);
      expect((await s.awardScore('pond', r.roundId, 999, eventId: 'c')).accepted, isFalse);
      expect((await s.awardScore('other', r.roundId, 5, eventId: 'd')).accepted, isFalse);
    });
  });

  group('Rule C/D: three rounds per game per day, unlimited with premium', () {
    test('three rounds per game; the fourth is refused even with gems', () async {
      final s = make();
      await s.init();
      await s.grantGems(10);
      expect(s.getRemainingFreePlays('pond'), 3);
      for (var i = 0; i < 3; i++) {
        final r = await play(s, 'pond');
        expect(r.entryType, EntryType.free);
      }
      expect(s.getRemainingFreePlays('pond'), 0);
      expect(s.canStartGame('pond'), StartEligibility.dailyLimit);
      final res = await s.startGame('pond', requestId: nextReq());
      expect(res.status, StartStatus.dailyLimit);
      expect(s.getGemBalance(), 10, reason: 'gems can no longer buy rounds');
      expect(s.getRewardHistory().where((t) => t.type == TxType.spent), isEmpty);
    });

    test('counts are independent per game', () async {
      final s = make();
      await s.init();
      for (var i = 0; i < 3; i++) {
        await play(s, 'pond');
      }
      expect(s.canStartGame('butterfly'), StartEligibility.free);
      expect((await play(s, 'butterfly')).entryType, EntryType.free);
    });

    test('premium has no daily limit and never spends gems', () async {
      premium = true;
      final s = make();
      await s.init();
      await s.grantGems(2);
      for (var i = 0; i < 3; i++) {
        expect((await play(s, 'pond')).entryType, EntryType.free, reason: 'free rounds are used first');
      }
      expect(s.canStartGame('pond'), StartEligibility.premium);
      for (var i = 0; i < 7; i++) {
        expect((await play(s, 'pond')).entryType, EntryType.premium);
      }
      expect(s.getDailyPlayStats()['pond']!.paidPlaysUsed, 7);
      expect(s.getGemBalance(), 2);
    });

    test('switching premium off brings the limit back the same day', () async {
      premium = true;
      final s = make();
      await s.init();
      for (var i = 0; i < 4; i++) {
        await play(s, 'pond');
      }
      premium = false;
      expect(s.canStartGame('pond'), StartEligibility.dailyLimit);
      expect((await s.startGame('pond', requestId: nextReq())).status, StartStatus.dailyLimit);
    });

    test('rapid repeated Start with one request id starts one round', () async {
      final s = make();
      await s.init();
      final results = await Future.wait([for (var i = 0; i < 5; i++) s.startGame('pond', requestId: 'same-tap')]);
      expect(results.every((r) => r.started), isTrue);
      expect(results.map((r) => r.round!.roundId).toSet(), hasLength(1));
      expect(s.getRemainingFreePlays('pond'), 3, reason: 'starting alone never uses a play');
    });

    test('concurrent starts with different requests never exceed the limit', () async {
      final s = make();
      await s.init();
      final results = await Future.wait([for (var i = 0; i < 6; i++) s.startGame('pond', requestId: 'r$i')]);
      expect(results.where((r) => r.started), hasLength(3));
      expect(results.where((r) => r.status == StartStatus.dailyLimit), hasLength(3));
    });

    test('a failed start does not use up a round', () async {
      final s = make();
      await s.init();
      store.failNextSaves = 1;
      final failed = await s.startGame('pond', requestId: nextReq());
      expect(failed.status, StartStatus.failed);
      expect(s.getRemainingFreePlays('pond'), 3);
    });

    test('disabled games cannot start', () async {
      final s = make();
      await s.init();
      disabled.add('pond');
      final r = await s.startGame('pond', requestId: nextReq());
      expect(r.status, StartStatus.disabled);
      expect(s.getRemainingFreePlays('pond'), 3);
    });
  });

  group('Rule E: a play counts only after one minute', () {
    test('quitting before a minute does not use up a play', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.completeGame('pond', r.roundId, 0, playedSeconds: 59);
      expect(s.getRemainingFreePlays('pond'), 3);
      expect(s.round(r.roundId)!.counted, isFalse);
      expect(s.canStartGame('pond'), StartEligibility.free);
    });

    test('a full minute uses up exactly one play', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.completeGame('pond', r.roundId, 0, playedSeconds: 60);
      await s.completeGame('pond', r.roundId, 0, playedSeconds: 60);
      expect(s.getRemainingFreePlays('pond'), 2);
    });

    test('reaching a minute counts at once, even if the app is closed after', () async {
      var s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.recordPlayTime('pond', r.roundId, 30);
      expect(s.getRemainingFreePlays('pond'), 3);
      await s.recordPlayTime('pond', r.roundId, 60);
      expect(s.getRemainingFreePlays('pond'), 2);
      await s.recordPlayTime('pond', r.roundId, 70);
      await s.completeGame('pond', r.roundId, 0, playedSeconds: 75);
      expect(s.getRemainingFreePlays('pond'), 2, reason: 'never counted twice');
      s = make();
      await s.init();
      expect(s.getRemainingFreePlays('pond'), 2);
    });

    test('a round in progress holds a play, so the limit cannot be beaten', () async {
      final s = make();
      await s.init();
      await play(s, 'pond');
      await play(s, 'pond');
      final third = await start(s, 'pond');
      expect(s.canStartGame('pond'), StartEligibility.dailyLimit);
      await s.completeGame('pond', third.roundId, 0, playedSeconds: 20); // quit early
      expect(s.canStartGame('pond'), StartEligibility.free);
      expect(s.getRemainingFreePlays('pond'), 1);
    });

    test('a crash before a minute does not use a play; gems are kept', () async {
      var s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 25, eventId: 'a');
      // App killed here, 30 seconds in. Relaunch:
      s = make();
      await s.init();
      expect(s.getGemBalance(), 1);
      expect(s.getRemainingFreePlays('pond'), 3);
      expect(s.round(r.roundId)!.status, RoundStatus.abandoned);
      final late = await s.awardScore('pond', r.roundId, 20, eventId: 'b');
      expect(late.accepted, isFalse);
    });
  });

  group('Rule F: daily reset', () {
    test('counters reset on a new local day, gems do not', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 40, eventId: 'a');
      await s.completeGame('pond', r.roundId, 40, playedSeconds: 60);
      await play(s, 'pond');
      await play(s, 'pond');
      expect(s.getRemainingFreePlays('pond'), 0);

      now = DateTime(2026, 10, 28, 23, 59, 59);
      expect(s.getRemainingFreePlays('pond'), 0);
      now = DateTime(2026, 10, 29, 0, 0, 1);
      expect(s.getRemainingFreePlays('pond'), 3);
      expect(s.getGemBalance(), 2);
    });

    test('restart on the same day does not reset counts', () async {
      var s = make();
      await s.init();
      await play(s, 'pond');
      await play(s, 'pond');
      s = make();
      await s.init();
      expect(s.getRemainingFreePlays('pond'), 1);
    });

    test('moving the clock backwards does not unlock free plays', () async {
      final s = make();
      await s.init();
      for (var i = 0; i < 3; i++) {
        await play(s, 'pond');
      }
      now = DateTime(2026, 10, 27, 12);
      expect(s.today(), '2026-10-28');
      expect(s.getRemainingFreePlays('pond'), 0);
    });
  });

  group('completion', () {
    test('completing twice never awards twice', () async {
      final s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 45, eventId: 'a');
      final a = await s.completeGame('pond', r.roundId, 45, playedSeconds: 60);
      final b = await s.completeGame('pond', r.roundId, 45, playedSeconds: 60);
      expect(a!.gemsEarned, 2);
      expect(b!.gemsEarned, 2);
      expect(s.getGemBalance(), 2);
      expect(s.getDailyPlayStats()['pond']!.totalRoundsCompleted, 1);
      expect(s.getDailyPlayStats()['pond']!.totalScore, 45);
    });

    test('scores after completion are rejected', () async {
      final s = make();
      await s.init();
      final r = await play(s, 'pond');
      final late = await s.awardScore('pond', r.roundId, 20, eventId: 'x');
      expect(late.accepted, isFalse);
      expect(s.getGemBalance(), 0);
    });

    test('everything persists across restarts', () async {
      var s = make();
      await s.init();
      final r = await start(s, 'pond');
      await s.awardScore('pond', r.roundId, 30, eventId: 'a');
      await s.awardScore('pond', r.roundId, 30, eventId: 'b');
      await s.completeGame('pond', r.roundId, 60, playedSeconds: 60);
      s = make();
      await s.init();
      expect(s.getGemBalance(), 3);
      expect(s.getRewardHistory().first.type, TxType.earned);
      expect(s.summaryFor(r.roundId)!.score, 60);
    });
  });
}
