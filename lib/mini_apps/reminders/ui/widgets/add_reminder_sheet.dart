import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../logic/quick_times.dart';
import 'leave_by_sheet.dart';

class NewReminder {
  const NewReminder(this.text, this.due);

  final String text;
  final DateTime due;
}

Future<NewReminder?> showAddReminderSheet(BuildContext context, String initialText) {
  return showModalBottomSheet<NewReminder>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _AddReminderSheet(initialText: initialText),
  );
}

class _AddReminderSheet extends StatefulWidget {
  const _AddReminderSheet({required this.initialText});

  final String initialText;

  @override
  State<_AddReminderSheet> createState() => _AddReminderSheetState();
}

class _AddReminderSheetState extends State<_AddReminderSheet> {
  late final TextEditingController _text = TextEditingController(text: widget.initialText);
  DateTime? _due;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _pickCustom() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(now));
    if (time == null) return;
    setState(() => _due = DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  Future<void> _pickLeaveBy() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(now));
    if (time == null || !mounted) return;
    final event = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    final start = await showLeaveBySheet(context, event);
    if (start != null) setState(() => _due = start);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Spacing.screen, Spacing.screen, Spacing.screen,
        MediaQuery.of(context).viewInsets.bottom + Spacing.screen,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(controller: _text, autofocus: true, decoration: const InputDecoration(labelText: 'Remind me to')),
          const SizedBox(height: Spacing.lg),
          Wrap(
            spacing: Spacing.sm,
            children: [
              for (final q in quickTimes)
                ChoiceChip(
                  label: Text(q.label),
                  selected: _due == q.resolve(now),
                  onSelected: (_) => setState(() => _due = q.resolve(DateTime.now())),
                ),
              ActionChip(label: const Text('Pick a time'), onPressed: _pickCustom),
              ActionChip(label: const Text('Leave by...'), onPressed: _pickLeaveBy),
            ],
          ),
          const SizedBox(height: Spacing.lg),
          SunButton(
            label: 'Set reminder',
            onPressed: _due == null ? null : () => Navigator.pop(context, NewReminder(_text.text, _due!)),
          ),
        ],
      ),
    );
  }
}
