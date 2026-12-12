import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/focus_session.dart';

class SessionHistoryTile extends StatelessWidget {
  const SessionHistoryTile({super.key, required this.session});

  final FocusSession session;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final time = session.startedAt;
    final timeStr =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.sm),
      child: Row(
        children: [
          Icon(
            session.completed ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 20,
            color: session.completed
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(width: Spacing.sm),
          Expanded(
            child: Text(session.taskName, style: text.bodyLarge),
          ),
          Text(
            '$timeStr · ${session.durationMinutes}m',
            style: text.bodyMedium,
          ),
        ],
      ),
    );
  }
}
