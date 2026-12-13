import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';

class BatteryHelpScreen extends StatelessWidget {
  const BatteryHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Battery help')),
      body: ListView(
        padding: const EdgeInsets.all(Spacing.screen),
        children: [
          Text(
            'Some phones stop apps from sending notifications to save battery. '
            'If reminders arrive late or not at all, turn off battery limits for Solnest. '
            'Menu names differ by phone.',
            style: text.bodyLarge,
          ),
          const SizedBox(height: Spacing.lg),
          const _Step('Android (most phones)', 'Settings > Apps > Solnest > Battery > choose "Unrestricted" or "No restrictions".'),
          const _Step('Samsung', 'Settings > Apps > Solnest > Battery. Turn off "Put app to sleep" and set to "Unrestricted".'),
          const _Step('Xiaomi, Redmi, POCO', 'Settings > Apps > Manage apps > Solnest > Battery saver > "No restrictions". Also turn on "Autostart".'),
          const _Step('Other brands', 'Search your phone settings for "battery" and "Solnest" and allow background activity.'),
          const _Step('Exact alarms', 'Settings > Apps > Special access > Alarms and reminders > allow Solnest.'),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step(this.title, this.body);

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(body, style: text.bodyMedium),
        ],
      ),
    );
  }
}
