import 'package:material_ui/material_ui.dart';

import '../../../core/mini_app/mini_app.dart';
import '../../../core/widgets/icon_tile.dart';
import '../../../core/widgets/surface_card.dart';

class ToolTile extends StatelessWidget {
  const ToolTile({super.key, required this.app, required this.onTap});

  final MiniApp app;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: SizedBox(
        height: 92,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconTile(icon: app.icon, tint: app.tint),
            Text(app.name, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
