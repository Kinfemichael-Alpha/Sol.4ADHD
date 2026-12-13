import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/backup/backup_service.dart';

class BackupExportPanel extends StatefulWidget {
  const BackupExportPanel({super.key, required this.service});

  final BackupService service;

  @override
  State<BackupExportPanel> createState() => _BackupExportPanelState();
}

class _BackupExportPanelState extends State<BackupExportPanel> {
  String? _text;

  Future<void> _create() async {
    final text = await widget.service.exportText();
    if (mounted) setState(() => _text = text);
  }

  Future<void> _copy() async {
    final text = _text;
    if (text == null) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup copied')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Export', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        FilledButton(onPressed: _create, child: const Text('Create backup')),
        if (_text != null) ...[
          const SizedBox(height: 8),
          OutlinedButton(onPressed: _copy, child: const Text('Copy backup')),
          const SizedBox(height: 8),
          SelectableText(_text!, style: const TextStyle(fontSize: 12)),
        ],
      ],
    );
  }
}
