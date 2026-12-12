import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import '../theme/spacing.dart';

class SunButton extends StatelessWidget {
  const SunButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: SolnestColors.sun,
          foregroundColor: SolnestColors.ink,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          textStyle: Theme.of(context).textTheme.labelLarge,
          minimumSize: const Size.fromHeight(Spacing.tap),
        ),
        child: Text(label),
      ),
    );
  }
}
