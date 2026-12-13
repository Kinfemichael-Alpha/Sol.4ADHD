import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/mini_app.dart';
import '../../core/mini_app/nest_controller.dart';
import '../../core/theme/spacing.dart';
import 'widgets/add_tool_tile.dart';
import 'widgets/empty_nest.dart';
import 'widgets/nest_header.dart';
import 'widgets/tool_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onOpenLibrary,
    required this.onOpenSettings,
    required this.onOpenMiniApp,
  });

  final NestController controller;
  final VoidCallback onOpenLibrary;
  final VoidCallback onOpenSettings;
  final ValueChanged<MiniApp> onOpenMiniApp;

  @override
  Widget build(BuildContext context) {
    final installed = controller.installed;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            NestHeader(onOpenSettings: onOpenSettings),
            const SizedBox(height: Spacing.xs),
            Text(
              installed.isEmpty
                  ? 'Start with one tool. Ignore the rest.'
                  : '${installed.length} tool'
                      '${installed.length == 1 ? '' : 's'} ready when you are.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: Spacing.xl),
            if (installed.isEmpty) const EmptyNest(),
            if (installed.isNotEmpty)
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: Spacing.md,
                crossAxisSpacing: Spacing.md,
                childAspectRatio: 1.2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final app in installed)
                    ToolTile(app: app, onTap: () => onOpenMiniApp(app)),
                ],
              ),
            const SizedBox(height: Spacing.md),
            AddToolTile(onTap: onOpenLibrary),
          ],
        ),
      ),
    );
  }
}
