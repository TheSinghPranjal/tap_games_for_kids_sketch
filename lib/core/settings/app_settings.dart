import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show ThemeMode;

import 'settings_store.dart';

/// Every player preference, persisted through a [SettingsStore]: language,
/// theme, sound effects, music, vibration, accessibility (reduced motion,
/// little-kid mode) and favourites. Acts as the AccessibilityController for
/// all games.
class AppSettings extends ChangeNotifier {
  AppSettings({SettingsStore? store}) : _store = store ?? PrefsSettingsStore();

  final SettingsStore _store;

  /// Writes are skipped until [load] has run (e.g. in widget tests).
  bool _loaded = false;

  static const _kMuted = 'settings.muted';
  static const _kMusic = 'settings.music';
  static const _kVibration = 'settings.vibration';
  static const _kLanguage = 'settings.language';
  static const _kTheme = 'settings.themeMode';
  static const _kReduced = 'settings.reducedMotion';
  static const _kSimple = 'settings.simpleMode';
  static const _kFav = 'settings.favorites';
  static const _kPremium = 'settings.debugPremium';

  /// Sound effects off. (Music has its own switch.)
  bool muted = false;
  bool musicOn = true;
  bool vibrationOn = true;

  /// ISO 639-1 code of the chosen language. English until the player picks.
  String languageCode = 'en';
  ThemeMode themeMode = ThemeMode.system;

  bool reducedMotion = false;

  /// Slower objects, bigger hit areas and longer rounds for ages ~2-4.
  bool simpleMode = false;
  final Set<String> favorites = {};

  bool _premium = false;

  /// Premium removes the 3-rounds-a-day limit. There are no purchases yet, so
  /// it can only be switched on from the debug-only Settings toggle: in
  /// release builds [kDebugMode] is the constant `false`, so this is always
  /// false and a value stored by a debug build is ignored.
  bool get isPremium => kDebugMode && _premium;

  /// Set from MediaQuery when the OS asks for fewer animations.
  bool systemReducedMotion = false;

  bool get effectiveReducedMotion => reducedMotion || systemReducedMotion;
  bool get soundOn => !muted;

  Future<void> load() async {
    final p = _store;
    await p.init();
    _loaded = true;
    muted = p.getBool(_kMuted) ?? false;
    musicOn = p.getBool(_kMusic) ?? true;
    vibrationOn = p.getBool(_kVibration) ?? true;
    languageCode = p.getString(_kLanguage) ?? 'en';
    themeMode = ThemeMode.values.asNameMap()[p.getString(_kTheme)] ?? ThemeMode.system;
    reducedMotion = p.getBool(_kReduced) ?? false;
    simpleMode = p.getBool(_kSimple) ?? false;
    _premium = kDebugMode && (p.getBool(_kPremium) ?? false);
    favorites
      ..clear()
      ..addAll(p.getStringList(_kFav) ?? const []);
    notifyListeners();
  }

  void setMuted(bool v) => _set(() => muted = v, () => _store.setBool(_kMuted, v));
  void setSoundOn(bool v) => setMuted(!v);
  void setMusicOn(bool v) => _set(() => musicOn = v, () => _store.setBool(_kMusic, v));
  void setVibrationOn(bool v) => _set(() => vibrationOn = v, () => _store.setBool(_kVibration, v));
  void setLanguage(String code) => _set(() => languageCode = code, () => _store.setString(_kLanguage, code));
  void setThemeMode(ThemeMode m) => _set(() => themeMode = m, () => _store.setString(_kTheme, m.name));
  void setReducedMotion(bool v) => _set(() => reducedMotion = v, () => _store.setBool(_kReduced, v));
  void setSimpleMode(bool v) => _set(() => simpleMode = v, () => _store.setBool(_kSimple, v));

  /// Debug builds only; a no-op in release.
  void setDebugPremium(bool v) {
    if (!kDebugMode) return;
    _set(() => _premium = v, () => _store.setBool(_kPremium, v));
  }

  void toggleFavorite(String gameId) => _set(
    () => favorites.contains(gameId) ? favorites.remove(gameId) : favorites.add(gameId),
    () => _store.setStringList(_kFav, favorites.toList()),
  );

  void _set(void Function() change, Future<void> Function() persist) {
    change();
    if (_loaded) unawaited(persist());
    notifyListeners();
  }
}
