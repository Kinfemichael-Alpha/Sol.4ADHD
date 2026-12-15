import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';

/// Lets the user rate today's energy: low, medium, high, or not set.
class EnergySelector extends StatelessWidget {
  const EnergySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Energy today', style: text.titleSmall),
        const SizedBox(height: Spacing.xs),
        Wrap(
          spacing: Spacing.xs,
          children: [
            for (final option in const [null, 1, 2, 3])
              ChoiceChip(
                label: Text(_label(option)),
                selected: value == option,
                onSelected: (_) => onChanged(option),
              ),
          ],
        ),
      ],
    );
  }

  static String _label(int? level) => switch (level) {
        1 => 'Low',
        2 => 'Medium',
        3 => 'High',
        _ => 'Not set',
      };
}
