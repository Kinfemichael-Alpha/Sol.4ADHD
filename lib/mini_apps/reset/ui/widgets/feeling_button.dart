import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';

class FeelingButton extends StatelessWidget {
  const FeelingButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? SolnestColors.nest : SolnestColors.mist,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? SolnestColors.nest : SolnestColors.line,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : SolnestColors.ink,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
