import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/evening_review.dart';
import '../../logic/habits_controller.dart';

class EveningCheckinView extends StatelessWidget {
  const EveningCheckinView({super.key, required this.controller});

  final HabitsController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final items = eveningReview(controller.habits, controller.log, DateTime.now());
    final counts = <String, int>{};
    for (final item in items) {
      counts[item.status] = (counts[item.status] ?? 0) + 1;
    }
    final summary =
        'Done ${counts['done'] ?? 0}, tiny ${counts['tiny'] ?? 0}, '
        'freeze ${counts['freeze'] ?? 0}, skipped ${counts[skippedStatus] ?? 0}.';
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Text(summary, style: text.bodyLarge),
        const SizedBox(height: Spacing.lg),
        for (final item in items) ...[
          _ReviewRow(item: item),
          const SizedBox(height: Spacing.sm),
        ],
      ],
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.item});

  final EveningReviewItem item;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(child: Text(item.habit.name, style: text.titleMedium)),
        Text(
          _label(item.status),
          style: text.bodyMedium?.copyWith(color: _color(context, item.status)),
        ),
      ],
    );
  }

  String _label(String status) => status == skippedStatus ? 'Skipped' : status;

  /// Skipped days use a neutral color, never red.
  Color _color(BuildContext context, String status) {
    final scheme = Theme.of(context).colorScheme;
    return status == skippedStatus ? scheme.outline : scheme.onSurface;
  }
}
