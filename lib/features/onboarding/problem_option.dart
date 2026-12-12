import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/icon_tile.dart';
import '../../core/widgets/surface_card.dart';

class ProblemOption extends StatelessWidget {
  const ProblemOption({super.key, required this.app, required this.onPick});

  final MiniApp app;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      onTap: onPick,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          IconTile(icon: app.icon, tint: app.tint, size: 52),
          const SizedBox(width: Spacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(app.problem, style: text.titleMedium),
                const SizedBox(height: Spacing.xs),
                Text(app.problemHint, style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
