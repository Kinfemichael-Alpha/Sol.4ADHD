import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/nest_controller.dart';
import '../../core/theme/spacing.dart';
import 'library_row.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key, required this.controller});

  final NestController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Tool library', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final groups = controller.registry.byCategory();
          return ListView(
            padding: const EdgeInsets.all(Spacing.screen),
            children: [
              Text('Add what helps. Ignore the rest.', style: text.bodyLarge),
              for (final entry in groups.entries) ...[
                const SizedBox(height: Spacing.xl),
                Text(entry.key.label, style: text.bodyMedium),
                const SizedBox(height: Spacing.sm),
                for (final app in entry.value) ...[
                  LibraryRow(
                    app: app,
                    added: controller.isInstalled(app.id),
                    onAdd: () => controller.install(app.id),
                    onRemove: () => controller.remove(app.id),
                  ),
                  const SizedBox(height: Spacing.sm),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}
