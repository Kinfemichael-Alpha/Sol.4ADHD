import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/icon_tile.dart';
import '../../core/widgets/surface_card.dart';

class LibraryRow extends StatelessWidget {
  const LibraryRow({
    super.key,
    required this.app,
    required this.added,
    required this.onAdd,
    required this.onRemove,
  });

  final MiniApp app;
  final bool added;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Row(
        children: [
          IconTile(icon: app.icon, tint: app.tint),
          const SizedBox(width: Spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(app.name, style: text.titleMedium),
                Text(app.tagline, style: text.bodyMedium),
              ],
            ),
          ),
          if (added)
            TextButton(
              onPressed: onRemove,
              child: Text('Remove ${app.name}', semanticsLabel: 'Remove ${app.name}'),
            ),
          if (!added)
            FilledButton(
              onPressed: onAdd,
              child: Text('Add', semanticsLabel: 'Add ${app.name}'),
            ),
        ],
      ),
    );
  }
}
