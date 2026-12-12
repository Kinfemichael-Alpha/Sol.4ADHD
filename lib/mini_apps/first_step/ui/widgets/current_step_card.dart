import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class CurrentStepCard extends StatelessWidget {
  const CurrentStepCard({
    super.key,
    required this.number,
    required this.total,
    required this.step,
  });

  final int number;
  final int total;
  final String step;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(Spacing.xl),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SolnestColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Step $number of $total', style: text.bodyMedium),
          const SizedBox(height: Spacing.lg),
          Text(step, style: text.titleLarge?.copyWith(fontSize: 26)),
          const SizedBox(height: Spacing.lg),
          LinearProgressIndicator(
            value: (number - 1) / total,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
