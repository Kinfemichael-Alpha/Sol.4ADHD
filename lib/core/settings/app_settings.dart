import 'package:material_ui/material_ui.dart';

import '../storage/key_value_store.dart';

/// Small, persisted app preferences that are not tied to the nest contents.
class AppSettings extends ChangeNotifier {
  AppSettings(this._store);

  static const themeModeKey = 'app.themeMode';

  final KeyValueStore _store;
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> load() async {
    _themeMode = _decode(await _store.readString(themeModeKey));
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    await _store.writeString(themeModeKey, mode.name);
    notifyListeners();
  }

  static ThemeMode _decode(String? raw) => switch (raw) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
}
