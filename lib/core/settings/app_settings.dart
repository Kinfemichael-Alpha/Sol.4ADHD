import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../storage/key_value_store.dart';

class AppSettings extends ChangeNotifier {
  AppSettings(this._store);

  static const mutedKey = 'settings.notifications_off';
  static const soundOffKey = 'settings.sound_off';
  static const vibrationOffKey = 'settings.vibration_off';
  static const themeKey = 'settings.theme';

  final KeyValueStore _store;
  bool _muted = false;
  bool _soundOff = false;
  bool _vibrationOff = false;
  ThemeMode _themeMode = ThemeMode.system;

  bool get notificationsOn => !_muted;
  bool get soundOn => !_soundOff;
  bool get vibrationOn => !_vibrationOff;
  ThemeMode get themeMode => _themeMode;

  static Future<bool> notificationsAllowed(KeyValueStore store) async =>
      !await store.readBool(mutedKey);

  Future<void> load() async {
    await _store.refresh();
    _muted = await _store.readBool(mutedKey);
    _soundOff = await _store.readBool(soundOffKey);
    _vibrationOff = await _store.readBool(vibrationOffKey);
    _themeMode = _parseTheme(await _store.readString(themeKey));
    notifyListeners();
  }

  Future<void> setNotificationsOn(bool on) =>
      _writeBool(mutedKey, !on, (v) => _muted = v);

  Future<void> setSoundOn(bool on) => _writeBool(soundOffKey, !on, (v) => _soundOff = v);

  Future<void> setVibrationOn(bool on) =>
      _writeBool(vibrationOffKey, !on, (v) => _vibrationOff = v);

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _store.writeString(themeKey, mode.name);
    notifyListeners();
  }

  Future<void> _writeBool(String key, bool value, void Function(bool) assign) async {
    assign(value);
    await _store.writeBool(key, value);
    notifyListeners();
  }

  ThemeMode _parseTheme(String? raw) => ThemeMode.values.firstWhere(
        (m) => m.name == raw,
        orElse: () => ThemeMode.system,
      );
}
