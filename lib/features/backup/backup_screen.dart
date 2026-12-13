import 'package:material_ui/material_ui.dart';

import '../../core/backup/backup_service.dart';
import '../../core/storage/key_value_store.dart';
import 'widgets/backup_export_panel.dart';
import 'widgets/backup_import_panel.dart';

class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key, required this.store});

  final KeyValueStore store;

  @override
  Widget build(BuildContext context) {
    final service = BackupService(store);
    return Scaffold(
      appBar: AppBar(title: const Text('Backup')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Your data stays on this phone. To move it to a new phone, '
            'copy the backup text here and paste it on the new phone. '
            'No server is used.',
          ),
          const SizedBox(height: 16),
          BackupExportPanel(service: service),
          const SizedBox(height: 24),
          BackupImportPanel(service: service),
        ],
      ),
    );
  }
}
