import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/tiny_action.dart';
import '../../logic/energy_rules.dart';
import 'add_action_row.dart';

class ShrunkPlanCard extends StatelessWidget {
  const ShrunkPlanCard({
    super.key,
    required this.mode,
    required this.actions,
    required this.slots,
    required this.onAdd,
    required this.onToggle,
  });

  final EnergyMode mode;
  final List<TinyAction> actions;
  final int slots;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Today plan: ${mode.label}', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text(mode.hint, style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          for (final action in actions)
            CheckboxListTile(
              dense: true,
              value: action.done,
              title: Text(action.text),
              onChanged: (_) => onToggle(action.id),
            ),
          if (slots > 0) AddActionRow(onAdd: onAdd),
        ]),
      ),
    );
  }
}
