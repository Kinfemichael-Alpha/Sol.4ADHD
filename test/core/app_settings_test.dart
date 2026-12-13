import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  test('defaults are on and follow the system theme', () async {
    final settings = AppSettings(MemoryStore());
    await settings.load();
    expect(settings.notificationsOn, isTrue);
    expect(settings.soundOn, isTrue);
    expect(settings.vibrationOn, isTrue);
    expect(settings.themeMode, ThemeMode.system);
  });

  test('toggles and theme persist across a reload', () async {
    final store = MemoryStore();
    final first = AppSettings(store);
    await first.setNotificationsOn(false);
    await first.setSoundOn(false);
    await first.setThemeMode(ThemeMode.dark);

    final second = AppSettings(store);
    await second.load();
    expect(second.notificationsOn, isFalse);
    expect(second.soundOn, isFalse);
    expect(second.vibrationOn, isTrue);
    expect(second.themeMode, ThemeMode.dark);
  });

  test('notifications gate reads the stored value', () async {
    final store = MemoryStore();
    expect(await AppSettings.notificationsAllowed(store), isTrue);
    await AppSettings(store).setNotificationsOn(false);
    expect(await AppSettings.notificationsAllowed(store), isFalse);
  });
}
