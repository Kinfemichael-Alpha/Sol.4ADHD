import 'package:material_ui/material_ui.dart';

Future<String?> showProofNoteDialog(BuildContext context, String? initial) async {
  final controller = TextEditingController(text: initial ?? '');
  final result = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Proof note'),
      content: TextField(
        controller: controller,
        maxLength: 120,
        decoration: const InputDecoration(
          labelText: 'Where is the receipt/confirmation?',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(controller.text),
          child: const Text('Save'),
        ),
      ],
    ),
  );
  controller.dispose();
  return result;
}
