import 'package:material_ui/material_ui.dart';

Future<String?> askSmallerStep(BuildContext context) {
  final text = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('What is an even smaller step?'),
      content: TextField(
        controller: text,
        autofocus: true,
        decoration: const InputDecoration(hintText: 'Something that takes a minute'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        TextButton(
          onPressed: () => Navigator.pop(context, text.text),
          child: const Text('Use it'),
        ),
      ],
    ),
  ).whenComplete(text.dispose);
}
