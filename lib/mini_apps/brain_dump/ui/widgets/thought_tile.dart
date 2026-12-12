import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class ThoughtTile extends StatelessWidget {
  const ThoughtTile({
    super.key,
    required this.text,
    required this.onBreakDown,
    required this.onRemind,
    required this.onDelete,
  });

  final String text;
  final VoidCallback onBreakDown;
  final VoidCallback onRemind;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.fromLTRB(Spacing.lg, Spacing.sm, Spacing.sm, Spacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          TextButton(onPressed: onBreakDown, child: const Text('Break down')),
          IconButton(tooltip: 'Remind me', onPressed: onRemind, icon: const Icon(Icons.notifications_none)),
          IconButton(
            tooltip: 'Delete thought',
            onPressed: onDelete,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}
