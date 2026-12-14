import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/reminder.dart';
import '../../logic/reminder_actions.dart';

class ReminderTile extends StatelessWidget {
  const ReminderTile({
    super.key,
    required this.reminder,
    required this.onAction,
    required this.onEdit,
    required this.onDelete,
  });

  final Reminder reminder;
  final void Function(String action) onAction;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  String _when(BuildContext context) {
    final due = reminder.due;
    final time = TimeOfDay.fromDateTime(due).format(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(due.year, due.month, due.day).difference(today).inDays;
    if (day == 0) return 'Today, $time';
    if (day == 1) return 'Tomorrow, $time';
    return '${due.day}/${due.month}, $time';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(reminder.text, style: text.bodyLarge),
          const SizedBox(height: Spacing.xs),
          Text(_when(context), style: text.bodyMedium),
          Wrap(
            spacing: Spacing.sm,
            children: [
              TextButton(onPressed: () => onAction(actionDone), child: const Text('Done')),
              TextButton(onPressed: () => onAction(actionSnooze), child: const Text('Snooze 10 min')),
              TextButton(onPressed: () => onAction(actionTomorrow), child: const Text('Tomorrow')),
              TextButton(onPressed: onEdit, child: const Text('Edit')),
              TextButton(onPressed: onDelete, child: const Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}
