import 'package:material_ui/material_ui.dart';

import '../../../core/backup/backup_service.dart';

class BackupImportPanel extends StatefulWidget {
  const BackupImportPanel({super.key, required this.service});

  final BackupService service;

  @override
  State<BackupImportPanel> createState() => _BackupImportPanelState();
}

class _BackupImportPanelState extends State<BackupImportPanel> {
  final _controller = TextEditingController();
  String? _message;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _restore() async {
    try {
      final count = await widget.service.importText(_controller.text.trim());
      if (mounted) {
        setState(() => _message = 'Restored $count settings. '
            'Close and open Solnest to see everything.');
      }
    } on FormatException catch (e) {
      if (mounted) setState(() => _message = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Restore', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          minLines: 3,
          maxLines: 8,
          decoration: const InputDecoration(
            labelText: 'Paste backup text',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        FilledButton(onPressed: _restore, child: const Text('Restore backup')),
        if (_message != null) ...[
          const SizedBox(height: 8),
          Text(_message!),
        ],
      ],
    );
  }
}
