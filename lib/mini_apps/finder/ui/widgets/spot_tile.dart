import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/finder_item.dart';

class SpotTile extends StatelessWidget {
  const SpotTile({super.key, required this.item, required this.onDelete});

  final FinderItem item;
  final VoidCallback onDelete;

  String _when(DateTime at) {
    final local = at.toLocal();
    final m = local.minute.toString().padLeft(2, '0');
    return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')} ${local.hour}:$m';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final path = item.photoPath;
    final hasPhoto = path != null && File(path).existsSync();
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.all(Spacing.md),
        leading: hasPhoto
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(path), width: 48, height: 48, fit: BoxFit.cover),
              )
            : const Icon(Icons.place_outlined),
        title: Text(item.label, style: text.titleMedium),
        subtitle: Text(
          [if (item.note.isNotEmpty) item.note, _when(item.savedAt)].join('\n'),
        ),
        trailing: IconButton(
          tooltip: 'Remove',
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }
}
