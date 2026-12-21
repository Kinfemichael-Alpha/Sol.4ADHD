import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/pad.dart';
import '../../logic/launch_controller.dart';
import '../../logic/pad_summary.dart';

class PadCard extends StatelessWidget {
  const PadCard({super.key, required this.pad, required this.controller});

  final Pad pad;
  final LaunchController controller;

  Future<void> _add(BuildContext context) async {
    final text = TextEditingController();
    final value = await showDialog<String>(
      context: context,
      builder: (_) => _AddItemDialog(controller: text),
    );
    text.dispose();
    if (value != null) await controller.addItem(pad.id, value);
  }

  @override
  Widget build(BuildContext context) {
    final items = controller.itemsOf(pad.id);
    return Card(
      child: ExpansionTile(
        title: Text(pad.name),
        subtitle: Text(padSummary(controller.doneCount(pad.id), items.length)),
        childrenPadding: const EdgeInsets.only(bottom: Spacing.sm),
        children: [
          for (final item in items)
            CheckboxListTile(
              value: controller.isTicked(pad.id, item),
              onChanged: (_) => controller.toggle(pad.id, item),
              title: Text(item),
              secondary: IconButton(
                tooltip: 'Remove $item',
                icon: const Icon(Icons.close),
                onPressed: () => controller.removeItem(pad.id, item),
              ),
            ),
          TextButton(onPressed: () => _add(context), child: const Text('Add item')),
        ],
      ),
    );
  }
}

class _AddItemDialog extends StatelessWidget {
  const _AddItemDialog({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add item'),
      content: TextField(controller: controller, autofocus: true, maxLength: 60),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('Add')),
      ],
    );
  }
}
