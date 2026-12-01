import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'app/app.dart';
import 'core/audio/audio_manager.dart';
import 'core/engine/game_definition.dart';
import 'core/rewards/reward_service.dart';
import 'core/rewards/reward_store.dart';
import 'core/settings/app_settings.dart';
import 'games/catalog.dart';

/// Composition root: builds the concrete services and hands them to the app.
Future<void> main() async {
  // debugPrint is not stripped from release builds; keep device logs clean.
  if (kReleaseMode) debugPrint = (String? message, {int? wrapWidth}) {};
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final registry = GameRegistry();
  registerAllGames(registry);
  final settings = AppSettings();
  await settings.load();
  final rewards = RewardService(
    store: PrefsRewardStore(),
    isGameEnabled: registry.isEnabled,
    isPremium: () => settings.isPremium,
  );
  await rewards.init();

  final audio = AudioManager(settings)..start();
  runApp(TinyThinkApp(rewards: rewards, settings: settings, audio: audio, registry: registry));
}
