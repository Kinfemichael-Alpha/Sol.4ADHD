import 'package:material_ui/material_ui.dart';

import '../screens/battery_help_screen.dart';

class BatteryHelpLink extends StatelessWidget {
  const BatteryHelpLink({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      icon: const Icon(Icons.battery_alert_outlined),
      label: const Text('Reminders late or missing? Battery help'),
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const BatteryHelpScreen()),
      ),
    );
  }
}
