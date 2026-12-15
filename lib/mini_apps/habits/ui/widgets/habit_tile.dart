import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../../../core/widgets/undo_snack.dart';
import '../../data/habit.dart';
import '../../logic/habits_controller.dart';
import 'habit_editor.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({
    super.key,
    required this.controller,
    required this.habit,
    this.tinyOnly = false,
  });

  final HabitsController controller;
  final Habit habit;

  /// On a low-energy day only the tiny step is offered.
  final bool tinyOnly;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final days = controller.weekView(habit.id);
    final streak = controller.streak(habit.id);
    final best = controller.bestStreak(habit.id);
    return GestureDetector(
      onLongPress: () => openHabitEditor(context, controller, habit),
      child: SurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(habit.name, style: text.titleMedium)),
                IconButton(
                  tooltip: 'Edit habit',
                  onPressed: () => openHabitEditor(context, controller, habit),
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
            if (habit.tiny.isNotEmpty)
              Text('Tiny: ${habit.tiny}', style: text.bodyMedium),
            const SizedBox(height: Spacing.sm),
            Text('Streak: $streak', style: text.bodyMedium),
            if (streak == 0 && best > 0) ...[
              Text('Best streak: $best', style: text.bodyMedium),
              const SizedBox(height: Spacing.sm),
            ],
            Row(
              children: [
                for (final done in days)
                  Tooltip(
                    message: done ? 'Active' : 'skipped',
                    child: Container(
                      width: 20,
                      height: 20,
                      margin: const EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: done ? scheme.primary : scheme.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Spacing.xs),
            Text('Grey day: skipped', style: text.bodySmall),
            const SizedBox(height: Spacing.sm),
            Wrap(
              spacing: Spacing.sm,
              children: [
                if (!tinyOnly) ...[
                  FilledButton(
                    onPressed: () => _markDone(context),
                    child: const Text('Done'),
                  ),
                  OutlinedButton(
                    onPressed: () => controller.markTiny(habit.id),
                    child: const Text('Tiny done'),
                  ),
                  TextButton(
                    onPressed: controller.canFreeze(habit.id)
                        ? () => controller.useFreeze(habit.id)
                        : null,
                    child: const Text('Freeze'),
                  ),
                  if (streak == 0 && best > 0)
                    TextButton(
                      onPressed: () => _markDone(context),
                      child: const Text('Start again today'),
                    ),
                ] else
                  FilledButton(
                    onPressed: () => controller.markTiny(habit.id),
                    child: const Text('Tiny done'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _markDone(BuildContext context) async {
    final undo = await controller.markDone(habit.id);
    if (undo == null || !context.mounted) return;
    showUndoSnack(context, '${habit.name} marked done.', () {
      controller.restore(undo);
    });
  }
}
