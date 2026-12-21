import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../storage/key_value_store.dart';
import 'quiet_hours.dart';

class AppSettings extends ChangeNotifier {
  AppSettings(this._store);

  static const mutedKey = 'settings.notifications_off';
  static const soundOffKey = 'settings.sound_off';
  static const vibrationOffKey = 'settings.vibration_off';
  static const themeKey = 'settings.theme';
  static const quietOnKey = 'settings.quiet_on';
  static const quietStartKey = 'settings.quiet_start';
  static const quietEndKey = 'settings.quiet_end';
  static const readAloudOnKey = 'settings.read_aloud_on';

  final KeyValueStore _store;
  bool _muted = false;
  bool _soundOff = false;
  bool _vibrationOff = false;
  ThemeMode _themeMode = ThemeMode.system;
  bool _readAloudOn = false;
  bool _quietOn = false;
  int _quietStart = QuietHours.defaultStart;
  int _quietEnd = QuietHours.defaultEnd;

  bool get notificationsOn => !_muted;
  bool get soundOn => !_soundOff;
  bool get vibrationOn => !_vibrationOff;
  bool get readAloud => _readAloudOn;
  ThemeMode get themeMode => _themeMode;
  bool get quietOn => _quietOn;
  QuietHours get quietHours => QuietHours(startMinutes: _quietStart, endMinutes: _quietEnd);

  static Future<QuietHours?> quietHoursFrom(KeyValueStore store) async {
    if (!await store.readBool(quietOnKey)) return null;
    return QuietHours(
      startMinutes: int.tryParse(await store.readString(quietStartKey) ?? '') ?? QuietHours.defaultStart,
      endMinutes: int.tryParse(await store.readString(quietEndKey) ?? '') ?? QuietHours.defaultEnd,
    );
  }

  static Future<bool> notificationsAllowed(KeyValueStore store) async =>
      !await store.readBool(mutedKey);

  Future<void> load() async {
    await _store.refresh();
    _muted = await _store.readBool(mutedKey);
    _soundOff = await _store.readBool(soundOffKey);
    _vibrationOff = await _store.readBool(vibrationOffKey);
    _readAloudOn = await _store.readBool(readAloudOnKey);
    _themeMode = _parseTheme(await _store.readString(themeKey));
    _quietOn = await _store.readBool(quietOnKey);
    _quietStart = int.tryParse(await _store.readString(quietStartKey) ?? '') ?? QuietHours.defaultStart;
    _quietEnd = int.tryParse(await _store.readString(quietEndKey) ?? '') ?? QuietHours.defaultEnd;
    notifyListeners();
  }

  Future<void> setNotificationsOn(bool on) =>
      _writeBool(mutedKey, !on, (v) => _muted = v);

  Future<void> setSoundOn(bool on) => _writeBool(soundOffKey, !on, (v) => _soundOff = v);

  Future<void> setVibrationOn(bool on) =>
      _writeBool(vibrationOffKey, !on, (v) => _vibrationOff = v);

  Future<void> setReadAloud(bool on) =>
      _writeBool(readAloudOnKey, on, (v) => _readAloudOn = v);

  Future<void> setQuietOn(bool on) => _writeBool(quietOnKey, on, (v) => _quietOn = v);

  Future<void> setQuietStart(int minutes) async {
    _quietStart = minutes;
    await _store.writeString(quietStartKey, '$minutes');
    notifyListeners();
  }

  Future<void> setQuietEnd(int minutes) async {
    _quietEnd = minutes;
    await _store.writeString(quietEndKey, '$minutes');
    notifyListeners();
  }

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
