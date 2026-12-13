import 'package:material_ui/material_ui.dart';

import '../../core/backup/backup_service.dart';
import '../../core/settings/app_settings.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/surface_card.dart';
import 'settings_about_section.dart';
import 'settings_backup_section.dart';
import 'settings_theme_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.backup,
    required this.installedCount,
    required this.onOpenLibrary,
    required this.onRestartOnboarding,
  });

  final AppSettings settings;
  final BackupService backup;
  final int installedCount;
  final VoidCallback onOpenLibrary;
  final VoidCallback onRestartOnboarding;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            SettingsThemeSection(settings: settings),
            const SizedBox(height: Spacing.xl),
            SettingsBackupSection(service: backup),
            const SizedBox(height: Spacing.xl),
            Text('Your tools', style: text.titleMedium),
            const SizedBox(height: Spacing.sm),
            SurfaceCard(
              onTap: onOpenLibrary,
              child: Row(
                children: [
                  Icon(Icons.grid_view_rounded, color: scheme.primary),
                  const SizedBox(width: Spacing.md),
                  Expanded(
                    child: Text(
                      installedCount == 1
                          ? '1 tool installed'
                          : '$installedCount tools installed',
                      style: text.bodyLarge,
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
            const SizedBox(height: Spacing.xl),
            Text('Start over', style: text.titleMedium),
            const SizedBox(height: Spacing.sm),
            SurfaceCard(
              onTap: () => _confirmRestart(context),
              child: Row(
                children: [
                  Icon(Icons.restart_alt, color: scheme.primary),
                  const SizedBox(width: Spacing.md),
                  Expanded(
                    child: Text(
                      'Replay the welcome setup',
                      style: text.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Spacing.xl),
            const SettingsAboutSection(),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmRestart(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Start over?'),
        content: const Text(
          'Your tools stay installed. You will see the welcome setup again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Start over'),
          ),
        ],
      ),
    );
    if (confirmed == true) onRestartOnboarding();
  }
}
