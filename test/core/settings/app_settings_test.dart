import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  test('defaults to system theme', () async {
    final settings = AppSettings(MemoryStore());
    await settings.load();
    expect(settings.themeMode, ThemeMode.system);
  });

  test('persists the chosen theme mode', () async {
    final store = MemoryStore();
    final settings = AppSettings(store);
    await settings.load();
    await settings.setThemeMode(ThemeMode.dark);

    final reloaded = AppSettings(store);
    await reloaded.load();
    expect(reloaded.themeMode, ThemeMode.dark);
  });

  test('unknown stored values fall back to system', () async {
    final store = MemoryStore();
    await store.writeString(AppSettings.themeModeKey, 'sepia');
    final settings = AppSettings(store);
    await settings.load();
    expect(settings.themeMode, ThemeMode.system);
  });
}
