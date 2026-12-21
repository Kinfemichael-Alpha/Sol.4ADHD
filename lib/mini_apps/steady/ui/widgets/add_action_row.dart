import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';

class AddActionRow extends StatefulWidget {
  const AddActionRow({super.key, required this.onAdd});

  final ValueChanged<String> onAdd;

  @override
  State<AddActionRow> createState() => _AddActionRowState();
}

class _AddActionRowState extends State<AddActionRow> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.sm),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: _controller,
            maxLength: 80,
            decoration: const InputDecoration(labelText: 'One tiny action'),
          ),
        ),
        const SizedBox(width: Spacing.sm),
        FilledButton(
          onPressed: () {
            widget.onAdd(_controller.text);
            _controller.clear();
          },
          child: const Text('Add'),
        ),
      ]),
    );
  }
}
