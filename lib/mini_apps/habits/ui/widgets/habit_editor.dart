import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/undo_snack.dart';
import '../../data/habit.dart';
import '../../logic/habits_controller.dart';
import 'edit_habit_dialog.dart';

/// Opens the edit dialog for [habit]. Handles rename and delete.
Future<void> openHabitEditor(
  BuildContext context,
  HabitsController controller,
  Habit habit,
) async {
  final result = await showEditHabitDialog(context, habit);
  if (result == null) return;
  if (result.delete) {
    if (context.mounted) await _confirmDelete(context, controller, habit);
  } else {
    await controller.rename(habit.id, result.name, tiny: result.tiny);
  }
}

Future<void> _confirmDelete(
  BuildContext context,
  HabitsController controller,
  Habit habit,
) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete this habit?'),
      content: Text('This removes "${habit.name}" and its check-ins.'),
      actions: [
        TextButton(
          style: _tapStyle,
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          style: _tapStyle,
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  if (ok != true || !context.mounted) return;
  final undo = await controller.delete(habit.id);
  if (undo == null || !context.mounted) return;
  showUndoSnack(context, '${habit.name} deleted.', () {
    controller.restoreDeleted(undo);
  });
}

final _tapStyle = TextButton.styleFrom(
  minimumSize: const Size(Spacing.tap, Spacing.tap),
);
