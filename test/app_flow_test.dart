import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tap_games_for_kids_sketch/app/app.dart';
import 'package:tap_games_for_kids_sketch/core/audio/audio_manager.dart';
import 'package:tap_games_for_kids_sketch/core/engine/game_definition.dart';
import 'package:tap_games_for_kids_sketch/core/rewards/reward_service.dart';
import 'package:tap_games_for_kids_sketch/core/rewards/reward_store.dart';
import 'package:tap_games_for_kids_sketch/core/settings/app_settings.dart';
import 'package:tap_games_for_kids_sketch/games/catalog.dart';
import 'package:tap_games_for_kids_sketch/screens/home_screen.dart';
import 'package:tap_games_for_kids_sketch/screens/hub_screen.dart';
import 'package:tap_games_for_kids_sketch/screens/intro_screen.dart';
import 'package:tap_games_for_kids_sketch/screens/play_screen.dart';
import 'package:tap_games_for_kids_sketch/screens/settings_screen.dart';
import 'package:tap_games_for_kids_sketch/ui/sketch_widgets.dart';

void main() {
  late RewardService rewards;
  late GameRegistry registry;
  late AppSettings settings;

  Future<void> pumpApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    registry = GameRegistry();
    registerAllGames(registry);
    settings = AppSettings()..muted = true;
    rewards = RewardService(
      store: MemoryRewardStore(),
      isGameEnabled: registry.isEnabled,
      isPremium: () => settings.isPremium,
    );
    await rewards.init();
    await tester.pumpWidget(
      TinyThinkApp(rewards: rewards, settings: settings, audio: AudioManager(settings), registry: registry),
    );
    await tester.pump();
    // Splash -> home -> games hub.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(HomeScreen), findsOneWidget);
    await tester.tap(find.text('Play\nGames'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(HubScreen), findsOneWidget);
  }

  Finder dots(int remaining) => find.byWidgetPredicate((w) => w is FreePlayDots && w.remaining == remaining);

  // The intro demo animates forever, so settle with fixed pumps.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Plays [n] full one-minute rounds of Pond Fish Catch behind the scenes.
  Future<void> usePlays(int n) async {
    for (var i = 0; i < n; i++) {
      final r = await rewards.startGame('pond_fish_catch', requestId: 'pre-$i');
      await rewards.completeGame('pond_fish_catch', r.round!.roundId, 0, playedSeconds: 60);
    }
  }

  Future<void> openPond(WidgetTester tester) async {
    await tester.tap(find.text('Pond Fish Catch'));
    await settle(tester);
    expect(find.byType(IntroScreen), findsOneWidget);
  }

  testWidgets('hub tabs split the 72 games into tap, drag and others', (tester) async {
    await pumpApp(tester);
    expect(find.text('Tap & Drag Games'), findsOneWidget);
    expect(dots(3), findsWidgets);

    int count(GameCategory c) => registry.all.where((g) => g.category == c).length;
    expect(registry.all, hasLength(72));
    expect(count(GameCategory.tap), 30);
    expect(count(GameCategory.drag), 26);
    expect(count(GameCategory.others), 16, reason: '15 learning games plus the tap-and-drag Clean My Room');

    // Opens on the Tap tab.
    expect(find.text('Pond Fish Catch'), findsOneWidget);
    expect(find.text('Shape Finder'), findsNothing);

    await tester.tap(find.text('Others'));
    await settle(tester);
    expect(find.text('Clean My Room'), findsOneWidget);
    expect(find.text('Shape Finder'), findsOneWidget);
    expect(find.text('Pond Fish Catch'), findsNothing);
  });

  testWidgets('a free round plays to the results and counts once', (tester) async {
    await pumpApp(tester);
    await openPond(tester);
    await tester.tap(find.text('Start'));
    await tester.tap(find.text('Start'), warnIfMissed: false); // rapid double tap
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(PlayScreen), findsOneWidget);
    expect(rewards.freePlaysUsed('pond_fish_catch'), 0, reason: 'a play counts after one minute, not at Start');

    // Play out the 60 second round.
    // Frames are clamped to 50ms of game time each, so step in real frames.
    for (var i = 0; i < 1260; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await settle(tester);
    expect(find.text('Games'), findsOneWidget);
    expect(rewards.getDailyPlayStats()['pond_fish_catch']!.totalRoundsCompleted, 1);

    expect(rewards.freePlaysUsed('pond_fish_catch'), 1);
    await tester.tap(find.text('Games'));
    await settle(tester);
    expect(dots(2), findsOneWidget);
  });

  testWidgets('leaving a round before one minute does not use up a play', (tester) async {
    await pumpApp(tester);
    await openPond(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(PlayScreen), findsOneWidget);
    for (var i = 0; i < 600; i++) {
      await tester.pump(const Duration(milliseconds: 50)); // 30 seconds of play
    }
    Navigator.of(tester.element(find.byType(PlayScreen))).pop();
    await settle(tester);
    expect(rewards.freePlaysUsed('pond_fish_catch'), 0);
    expect(rewards.canStartGame('pond_fish_catch'), StartEligibility.free);
  });

  testWidgets('after three rounds the game asks to come back tomorrow, even with gems', (tester) async {
    await pumpApp(tester);
    await rewards.grantGems(5);
    await usePlays(3);
    await tester.pump();
    expect(dots(0), findsOneWidget, reason: 'the hub card shows no rounds left');
    await openPond(tester);
    expect(find.text('Come back tomorrow for more free plays!'), findsOneWidget);
    await tester.tap(find.text('Start'), warnIfMissed: false);
    await settle(tester);
    expect(find.byType(PlayScreen), findsNothing);
    expect(find.byType(IntroScreen), findsOneWidget);
    expect(rewards.getGemBalance(), 5, reason: 'gems never buy extra rounds');
  });

  testWidgets('the debug Premium switch is in Settings, off by default, and lifts the limit', (tester) async {
    await pumpApp(tester);
    expect(settings.isPremium, isFalse);
    await tester.tap(find.bySemanticsLabel('Settings'));
    await settle(tester);
    // The settings list is lazy: scroll until the row is built, then fully on screen.
    await tester.scrollUntilVisible(
      find.text('Premium'),
      200,
      scrollable: find.descendant(of: find.byType(SettingsScreen), matching: find.byType(Scrollable)).first,
    );
    await tester.ensureVisible(find.text('Premium'));
    await settle(tester);
    expect(find.text('Developer (debug builds only)'), findsOneWidget);
    await tester.tap(find.text('Premium'));
    await tester.pump();
    expect(settings.isPremium, isTrue);
    Navigator.of(tester.element(find.byType(SettingsScreen))).pop();
    await settle(tester);

    await usePlays(3);
    await tester.pump();
    await openPond(tester);
    expect(find.text('Premium: play as much as you like!'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(PlayScreen), findsOneWidget);
  });

  testWidgets('hub cards fit on phones and iPads in both orientations', (tester) async {
    await pumpApp(tester);
    const sizes = [
      Size(375, 667),
      Size(430, 932),
      Size(744, 1133),
      Size(820, 1180),
      Size(1024, 1366),
      Size(1366, 1024),
    ];
    for (final size in sizes) {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await settle(tester);
      expect(tester.takeException(), isNull, reason: 'overflow at $size');
      // Scroll through the whole grid so every card gets laid out.
      for (var i = 0; i < 8; i++) {
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull, reason: 'overflow at $size');
      }
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 20000));
      await settle(tester);
    }
  });
}
