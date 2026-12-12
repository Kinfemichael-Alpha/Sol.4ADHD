import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/body_double_session.dart';

class RecentSessionsList extends StatelessWidget {
  const RecentSessionsList({super.key, required this.sessions});

  final List<BodyDoubleSession> sessions;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        for (final s in sessions)
          Padding(
            padding: const EdgeInsets.only(bottom: Spacing.sm),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: Spacing.sm),
                Expanded(child: Text(s.task, style: text.bodyLarge)),
                Text('${s.durationMinutes}m', style: text.bodyMedium),
              ],
            ),
          ),
      ],
    );
  }
}
