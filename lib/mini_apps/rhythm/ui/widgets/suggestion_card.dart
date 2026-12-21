import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../logic/rhythm_stats.dart';

class SuggestionCard extends StatelessWidget {
  const SuggestionCard({super.key, required this.stats, required this.onUse});

  final TaskStats stats;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(stats.task, style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text('${stats.samples} logged · median ${stats.medianMinutes} min · '
              'best window ${stats.finishAt}', style: text.bodySmall),
          Text('Average snoozes: ${stats.averageSnoozes.toStringAsFixed(1)}', style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          Text(stats.suggestionLine, style: text.titleSmall),
          const SizedBox(height: Spacing.xs),
          Text(stats.explanation, style: text.bodyMedium),
          const SizedBox(height: Spacing.sm),
          OutlinedButton(onPressed: onUse, child: const Text('Use in reminders')),
        ]),
      ),
    );
  }
}
