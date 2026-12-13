import 'package:shared_preferences/shared_preferences.dart';

import 'key_value_store.dart';

class PreferencesStore implements KeyValueStore {
  PreferencesStore(this._prefs);

  final SharedPreferences _prefs;

  static Future<PreferencesStore> open() async =>
      PreferencesStore(await SharedPreferences.getInstance());

  @override
  Future<void> refresh() => _prefs.reload();

  @override
  Future<String?> readString(String key) async => _prefs.getString(key);

  @override
  Future<void> writeString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  @override
  Future<List<String>> readList(String key) async =>
      _prefs.getStringList(key) ?? const [];

  @override
  Future<void> writeList(String key, List<String> value) async {
    await _prefs.setStringList(key, value);
  }

  @override
  Future<bool> readBool(String key) async => _prefs.getBool(key) ?? false;

  @override
  Future<void> writeBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  @override
  Future<Map<String, Object>> readAll() async {
    final all = <String, Object>{};
    for (final key in _prefs.getKeys()) {
      final value = _prefs.get(key);
      if (value is String || value is bool || value is List<String>) {
        all[key] = value!;
      }
    }
    return all;
  }
}
