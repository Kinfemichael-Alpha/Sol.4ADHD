import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class StepList extends StatelessWidget {
  const StepList({super.key, required this.steps, required this.onRemove});

  final List<String> steps;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          SurfaceCard(
            padding: const EdgeInsets.fromLTRB(Spacing.lg, Spacing.sm, Spacing.sm, Spacing.sm),
            child: Row(
              children: [
                Text('${i + 1}', style: text.titleMedium),
                const SizedBox(width: Spacing.md),
                Expanded(child: Text(steps[i], style: text.bodyLarge)),
                IconButton(
                  tooltip: 'Remove step ${i + 1}',
                  onPressed: () => onRemove(i),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          const SizedBox(height: Spacing.sm),
        ],
      ],
    );
  }
}
