import 'package:material_ui/material_ui.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/spacing.dart';

class AddToolTile extends StatelessWidget {
  const AddToolTile({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final color = dark ? SolnestColors.sun : SolnestColors.nestDark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(Spacing.radius),
      child: Container(
        height: 72,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Spacing.radius),
          border: Border.all(
            color: dark ? SolnestColors.nightMuted : SolnestColors.outline,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, color: color),
            const SizedBox(width: 10),
            Text(
              'Add a tool',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
