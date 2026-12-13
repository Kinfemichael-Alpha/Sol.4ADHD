import 'package:material_ui/material_ui.dart';

import '../../../core/settings/app_settings.dart';

class QuietHoursRows extends StatelessWidget {
  const QuietHoursRows({super.key, required this.settings});

  final AppSettings settings;

  Future<void> _pick(BuildContext context, int minutes, Future<void> Function(int) save) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (picked != null) await save(picked.hour * 60 + picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final quiet = settings.quietHours;
    final enabled = settings.quietOn;
    return Column(
      children: [
        SwitchListTile(
          title: const Text('Quiet hours'),
          subtitle: const Text('No reminders during these hours; they arrive when quiet ends'),
          value: enabled,
          onChanged: settings.setQuietOn,
        ),
        ListTile(
          enabled: enabled,
          title: const Text('Quiet from'),
          trailing: Text(TimeOfDay(hour: quiet.startMinutes ~/ 60, minute: quiet.startMinutes % 60).format(context)),
          onTap: () => _pick(context, quiet.startMinutes, settings.setQuietStart),
        ),
        ListTile(
          enabled: enabled,
          title: const Text('Quiet until'),
          trailing: Text(TimeOfDay(hour: quiet.endMinutes ~/ 60, minute: quiet.endMinutes % 60).format(context)),
          onTap: () => _pick(context, quiet.endMinutes, settings.setQuietEnd),
        ),
      ],
    );
  }
}
