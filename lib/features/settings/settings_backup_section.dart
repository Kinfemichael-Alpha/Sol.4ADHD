import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backup/backup_service.dart';
import '../../core/theme/spacing.dart';

class SettingsBackupSection extends StatelessWidget {
  const SettingsBackupSection({super.key, required this.service});

  final BackupService service;

  Future<void> _copy(BuildContext context) async {
    final json = await service.export();
    await Clipboard.setData(ClipboardData(text: json));
    if (context.mounted) _say(context, 'Backup copied to the clipboard.');
  }

  Future<void> _restore(BuildContext context) async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!context.mounted) return;
    final raw = data?.text?.trim() ?? '';
    if (raw.isEmpty) {
      _say(context, 'The clipboard is empty.');
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Restore this backup?'),
        content: const Text(
          'Matching data on this phone will be replaced. '
          'Tools that are not in the backup stay as they are.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Restore'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final result = await service.restore(raw);
    if (!context.mounted) return;
    _say(context, result.ok
        ? 'Restored ${result.count} items. Restart Solnest to see them.'
        : result.message ?? 'Could not restore that backup.');
  }

  void _say(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Backup', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Text(
          'Everything lives on this phone. Copy a backup to keep it safe, '
          'or paste one to move your data to a new phone.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: Spacing.md),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            FilledButton.icon(
              onPressed: () => _copy(context),
              icon: const Icon(Icons.copy_all_outlined),
              label: const Text('Copy backup'),
            ),
            OutlinedButton.icon(
              onPressed: () => _restore(context),
              icon: const Icon(Icons.restore_outlined),
              label: const Text('Restore from clipboard'),
            ),
          ],
        ),
      ],
    );
  }
}
