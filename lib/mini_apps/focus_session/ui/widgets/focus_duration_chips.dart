import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/focus_session_controller.dart';

class FocusDurationChips extends StatelessWidget {
  const FocusDurationChips({
    super.key,
    required this.minutes,
    required this.selected,
    required this.selectedColor,
    required this.onSelected,
  });

  final List<int> minutes;
  final int selected;
  final Color selectedColor;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.sm,
      children: minutes.map((m) {
        final isSelected = selected == m;
        return ChoiceChip(
          label: Text('$m min'),
          selected: isSelected,
          onSelected: (_) => onSelected(m),
          selectedColor: selectedColor,
          labelStyle: TextStyle(
            color: isSelected ? SolnestColors.ink : null,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }
}
