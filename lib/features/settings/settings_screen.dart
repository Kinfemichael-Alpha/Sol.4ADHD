import 'package:material_ui/material_ui.dart';

import '../../core/settings/app_settings.dart';
import '../../core/storage/key_value_store.dart';
import '../backup/backup_screen.dart';
import '../guide/guide_screen.dart';
import 'widgets/quiet_hours_rows.dart';
import 'widgets/settings_switch_row.dart';
import 'widgets/theme_picker.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.settings, required this.store});

  final AppSettings settings;
  final KeyValueStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => ListView(
          children: [
            SettingsSwitchRow(
              title: 'Notifications',
              subtitle: 'Turn off all reminders from Solnest',
              value: settings.notificationsOn,
              onChanged: settings.setNotificationsOn,
            ),
            SettingsSwitchRow(
              title: 'Sound',
              subtitle: 'Play a sound with reminders',
              value: settings.soundOn,
              onChanged: settings.setSoundOn,
            ),
            SettingsSwitchRow(
              title: 'Vibration',
              subtitle: 'Vibrate with reminders',
              value: settings.vibrationOn,
              onChanged: settings.setVibrationOn,
            ),
            SettingsSwitchRow(
              title: 'Read next step aloud',
              subtitle: 'Uses this phone only. Off by default.',
              value: settings.readAloud,
              onChanged: settings.setReadAloud,
            ),
            QuietHoursRows(settings: settings),
            const Divider(),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text('Theme'),
            ),
            ThemePicker(mode: settings.themeMode, onChanged: settings.setThemeMode),
            const Divider(),
            ListTile(
              title: const Text('User guide'),
              subtitle: const Text('How each tool works'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const GuideScreen()),
              ),
            ),
            ListTile(
              title: const Text('Backup'),
              subtitle: const Text('Move your data to a new phone'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => BackupScreen(store: store)),
              ),
            ),
            const ListTile(
              title: Text('Privacy'),
              subtitle: Text(
                'Everything stays on this phone. Solnest has no accounts, '
                'no servers, no analytics and no ads. The optional camera counter '
                'reads the camera live on this phone; no video or picture is '
                'saved or sent.',
              ),
            ),
            const ListTile(
              title: Text('License'),
              subtitle: Text('Apache License 2.0'),
            ),
          ],
        ),
      ),
    );
  }
}
