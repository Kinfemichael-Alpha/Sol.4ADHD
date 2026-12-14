import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../data/reminder.dart';
import 'add_reminder_sheet.dart';

Future<NewReminder?> showEditReminderSheet(BuildContext context, Reminder reminder) {
  return showModalBottomSheet<NewReminder>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _EditReminderSheet(reminder: reminder),
  );
}

class _EditReminderSheet extends StatefulWidget {
  const _EditReminderSheet({required this.reminder});

  final Reminder reminder;

  @override
  State<_EditReminderSheet> createState() => _EditReminderSheetState();
}

class _EditReminderSheetState extends State<_EditReminderSheet> {
  late final TextEditingController _text = TextEditingController(text: widget.reminder.text);
  late DateTime _due = widget.reminder.due;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _due,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_due));
    if (time == null) return;
    setState(() => _due = DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(_due).format(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Spacing.screen, Spacing.screen, Spacing.screen,
        MediaQuery.of(context).viewInsets.bottom + Spacing.screen,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _text,
            autofocus: true,
            maxLength: 200,
            decoration: const InputDecoration(labelText: 'Remind me to'),
          ),
          const SizedBox(height: Spacing.sm),
          OutlinedButton(onPressed: _pickTime, child: Text('Time: $time')),
          const SizedBox(height: Spacing.lg),
          SunButton(
            label: 'Save',
            onPressed: () => Navigator.pop(context, NewReminder(_text.text, _due)),
          ),
        ],
      ),
    );
  }
}
