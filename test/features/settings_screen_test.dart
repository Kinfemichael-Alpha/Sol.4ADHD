import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/backup/backup_manifest.dart';
import 'package:solnest/core/backup/backup_service.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/features/settings/settings_screen.dart';

void main() {
  testWidgets('settings screen changes and saves the theme mode', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = MemoryStore();
    final settings = AppSettings(store);
    await settings.load();
    await tester.pumpWidget(
      MaterialApp(
        home: SettingsScreen(
          settings: settings,
          backup: BackupService(store, const BackupManifest([])),
          installedCount: 2,
          onOpenLibrary: () {},
          onRestartOnboarding: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2 tools installed'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.dark);

    final reloaded = AppSettings(store);
    await reloaded.load();
    expect(reloaded.themeMode, ThemeMode.dark);
  });
}
