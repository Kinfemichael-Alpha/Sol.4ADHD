import 'package:material_ui/material_ui.dart';

import '../core/backup/backup_service.dart';
import '../core/mini_app/mini_app.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/settings/app_settings.dart';
import '../features/library/library_screen.dart';
import '../features/settings/settings_screen.dart';
import 'backup_manifest.dart';

void openLibrary(BuildContext context, NestController controller) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => LibraryScreen(controller: controller)),
  );
}

void openSettings(
  BuildContext context,
  NestController controller,
  AppSettings settings,
) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (ctx) => SettingsScreen(
        settings: settings,
        backup: BackupService(controller.store, buildBackupManifest()),
        installedCount: controller.installed.length,
        onOpenLibrary: () => openLibrary(ctx, controller),
        onRestartOnboarding: () async {
          await controller.restartOnboarding();
          if (ctx.mounted) Navigator.of(ctx).popUntil((route) => route.isFirst);
        },
      ),
    ),
  );
}

void openMiniApp(BuildContext context, MiniApp app) {
  Navigator.of(context).push(MaterialPageRoute<void>(builder: app.builder));
}
