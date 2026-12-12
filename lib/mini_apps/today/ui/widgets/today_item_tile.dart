import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/tints.dart';
import '../../data/today_item.dart';

class TodayItemTile extends StatelessWidget {
  const TodayItemTile({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
  });

  final TodayItem item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.sm),
      child: Material(
        color: item.done
            ? adaptiveTint(context, SolnestColors.tintMint)
            : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Spacing.radius),
          side: BorderSide(
            color: item.done ? Colors.transparent : scheme.outlineVariant,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(Spacing.radius),
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.lg,
              vertical: Spacing.md,
            ),
            child: Row(
              children: [
                Icon(
                  item.done ? Icons.check_circle : Icons.circle_outlined,
                  color: item.done
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outline,
                  size: 28,
                ),
                const SizedBox(width: Spacing.md),
                Expanded(
                  child: Text(
                    item.text,
                    style: text.bodyLarge?.copyWith(
                      decoration: item.done ? TextDecoration.lineThrough : null,
                      color: item.done ? Theme.of(context).colorScheme.outline : null,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  tooltip: 'Remove',
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
