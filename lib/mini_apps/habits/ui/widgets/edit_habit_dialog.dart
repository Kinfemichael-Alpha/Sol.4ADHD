import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/habit.dart';
import '../../logic/habit_edit.dart';

class EditHabitResult {
  const EditHabitResult.save(this.name, this.tiny) : delete = false;
  const EditHabitResult.delete()
      : name = '',
        tiny = '',
        delete = true;

  final String name;
  final String tiny;
  final bool delete;
}

Future<EditHabitResult?> showEditHabitDialog(
  BuildContext context,
  Habit habit,
) {
  return showDialog<EditHabitResult>(
    context: context,
    builder: (_) => _EditHabitDialog(habit: habit),
  );
}

class _EditHabitDialog extends StatefulWidget {
  const _EditHabitDialog({required this.habit});

  final Habit habit;

  @override
  State<_EditHabitDialog> createState() => _EditHabitDialogState();
}

class _EditHabitDialogState extends State<_EditHabitDialog> {
  late final _name = TextEditingController(text: widget.habit.name);
  late final _tiny = TextEditingController(text: widget.habit.tiny);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _tiny.dispose();
    super.dispose();
  }

  void _save() {
    final clean = cleanHabitName(_name.text);
    if (clean == null) {
      setState(() => _error = 'Name cannot be empty.');
      return;
    }
    Navigator.pop(context, EditHabitResult.save(clean, _tiny.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    return AlertDialog(
      title: const Text('Edit habit'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            maxLength: habitNameMax,
            decoration: InputDecoration(
              labelText: 'Habit name',
              errorText: _error,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          TextField(
            controller: _tiny,
            decoration: const InputDecoration(labelText: 'Tiny version'),
          ),
        ],
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size(Spacing.tap, Spacing.tap),
            foregroundColor: errorColor,
          ),
          onPressed: () => Navigator.pop(context, const EditHabitResult.delete()),
          child: const Text('Delete'),
        ),
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size(Spacing.tap, Spacing.tap),
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size(Spacing.tap, Spacing.tap),
          ),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
