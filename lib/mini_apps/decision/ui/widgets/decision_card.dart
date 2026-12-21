import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/decision.dart';
import '../../logic/decision_rules.dart';

class DecisionCard extends StatelessWidget {
  const DecisionCard({
    super.key,
    required this.decision,
    required this.seconds,
    required this.note,
    required this.onPick,
    required this.onUsual,
  });

  final Decision decision;
  final int seconds;
  final String? note;
  final ValueChanged<String> onPick;
  final ValueChanged<String?> onUsual;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(decision.question, style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(secondsLine(seconds), style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          for (final option in decision.options) ...[
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => onPick(option),
                  child: Text(option),
                ),
              ),
              IconButton(
                tooltip: decision.usual == option
                    ? 'Remove usual'
                    : 'Save as usual',
                onPressed: () => onUsual(
                  decision.usual == option ? null : option,
                ),
                icon: Icon(decision.usual == option
                    ? Icons.star
                    : Icons.star_border),
              ),
            ]),
            const SizedBox(height: Spacing.xs),
          ],
          Text(usualLine(decision), style: text.bodySmall),
          if (note != null) ...[
            const SizedBox(height: Spacing.sm),
            Text(note!, style: text.titleSmall),
          ],
        ]),
      ),
    );
  }
}
