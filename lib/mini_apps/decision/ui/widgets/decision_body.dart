import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/decision.dart';
import '../../logic/decision_rules.dart';
import 'add_decision_card.dart';
import 'decision_card.dart';

class DecisionBody extends StatelessWidget {
  const DecisionBody({
    super.key,
    required this.items,
    required this.index,
    required this.seconds,
    required this.note,
    required this.picked,
    required this.onSelect,
    required this.onPick,
    required this.onUsual,
    required this.onAdd,
    required this.onUse,
  });

  final List<Decision> items;
  final int index;
  final int seconds;
  final String? note;
  final String? picked;
  final ValueChanged<int> onSelect;
  final ValueChanged<String> onPick;
  final ValueChanged<String?> onUsual;
  final Future<bool> Function({
    required String question,
    required List<String> options,
  }) onAdd;
  final ValueChanged<String> onUse;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final decision = items[index];
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Text(
          'Choose from a few, not everything. 60 seconds, then good enough.',
          style: text.bodyLarge,
        ),
        const SizedBox(height: Spacing.md),
        Wrap(
          spacing: Spacing.sm,
          children: [
            for (final item in items)
              ChoiceChip(
                label: Text(item.question),
                selected: item.id == decision.id,
                onSelected: (_) => onSelect(items.indexOf(item)),
              ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        DecisionCard(
          decision: decision,
          seconds: seconds,
          note: note,
          onPick: onPick,
          onUsual: onUsual,
        ),
        if (note != null) ...[
          const SizedBox(height: Spacing.sm),
          OutlinedButton(
            onPressed: () => onUse(picked ?? chooseFor(decision)),
            child: const Text('Use as first step'),
          ),
        ],
        const SizedBox(height: Spacing.md),
        AddDecisionCard(onAdd: onAdd),
        const SizedBox(height: Spacing.md),
        Text(
          'Defaults and choices stay on this phone. No account, no sync.',
          style: text.bodySmall,
        ),
      ],
    );
  }
}
