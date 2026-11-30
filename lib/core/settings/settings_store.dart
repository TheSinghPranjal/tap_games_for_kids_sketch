import 'package:shared_preferences/shared_preferences.dart';

/// Storage boundary for player preferences, so [AppSettings] holds no
/// persistence code of its own (mirrors RewardStore).
abstract class SettingsStore {
  /// Called once before any read.
  Future<void> init();

  bool? getBool(String key);
  String? getString(String key);
  List<String>? getStringList(String key);

  Future<void> setBool(String key, bool value);
  Future<void> setString(String key, String value);
  Future<void> setStringList(String key, List<String> value);
}

class PrefsSettingsStore implements SettingsStore {
  SharedPreferences? _prefs;

  SharedPreferences get _p => _prefs ?? (throw StateError('PrefsSettingsStore.init() was not awaited'));

  @override
  Future<void> init() async => _prefs ??= await SharedPreferences.getInstance();

  @override
  bool? getBool(String key) => _p.getBool(key);
  @override
  String? getString(String key) => _p.getString(key);
  @override
  List<String>? getStringList(String key) => _p.getStringList(key);

  @override
  Future<void> setBool(String key, bool value) => _p.setBool(key, value);
  @override
  Future<void> setString(String key, String value) => _p.setString(key, value);
  @override
  Future<void> setStringList(String key, List<String> value) => _p.setStringList(key, value);
}

/// In-memory store for tests and previews.
class MemorySettingsStore implements SettingsStore {
  MemorySettingsStore([Map<String, Object>? initial]) : values = {...?initial};
  final Map<String, Object> values;

  @override
  Future<void> init() async {}

  @override
  bool? getBool(String key) => values[key] as bool?;
  @override
  String? getString(String key) => values[key] as String?;
  @override
  List<String>? getStringList(String key) => (values[key] as List?)?.cast<String>();

  @override
  Future<void> setBool(String key, bool value) async => values[key] = value;
  @override
  Future<void> setString(String key, String value) async => values[key] = value;
  @override
  Future<void> setStringList(String key, List<String> value) async => values[key] = List.of(value);
}
