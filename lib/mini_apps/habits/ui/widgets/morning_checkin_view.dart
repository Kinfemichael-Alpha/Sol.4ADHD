import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/habit.dart';
import '../../logic/checkin_planner.dart';
import '../../logic/habits_controller.dart';

class MorningCheckinView extends StatelessWidget {
  const MorningCheckinView({super.key, required this.controller});

  final HabitsController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final planned = planMorning(controller.habits, controller.log);
    if (planned.isEmpty) {
      return Center(child: Text('All done for today.', style: text.bodyLarge));
    }
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Text('Pick a few habits for today.', style: text.bodyLarge),
        const SizedBox(height: Spacing.lg),
        for (final habit in planned) ...[
          _HabitRow(controller: controller, habit: habit),
          const SizedBox(height: Spacing.md),
        ],
      ],
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({required this.controller, required this.habit});

  final HabitsController controller;
  final Habit habit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(habit.name, style: text.titleMedium),
        if (habit.tiny.isNotEmpty)
          Text('Tiny: ${habit.tiny}', style: text.bodyMedium),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          children: [
            FilledButton(
              onPressed: () => controller.markDone(habit.id),
              child: const Text('Done'),
            ),
            OutlinedButton(
              onPressed: () => controller.markTiny(habit.id),
              child: const Text('Tiny'),
            ),
          ],
        ),
      ],
    );
  }
}
