import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/energy_controller.dart';
import '../../logic/energy_mode.dart';
import '../../logic/habits_controller.dart';
import 'energy_selector.dart';
import 'habit_tile.dart';

class HabitsList extends StatelessWidget {
  const HabitsList({
    super.key,
    required this.controller,
    required this.energy,
  });

  final HabitsController controller;
  final LowEnergyController energy;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: Listenable.merge([controller, energy]),
      builder: (context, _) {
        final level = energy.today;
        final low = isLowEnergy(level);
        final visible = habitsForEnergy(controller.habits, level);
        return ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Build one small habit at a time.', style: text.bodyLarge),
            const SizedBox(height: Spacing.lg),
            EnergySelector(value: level, onChanged: energy.setEnergy),
            const SizedBox(height: Spacing.lg),
            if (low) ...[
              Text(lowEnergyLine, style: text.bodyMedium),
              const SizedBox(height: Spacing.sm),
            ],
            if (controller.habits.isEmpty)
              Text('No habits yet. Add one and check it off today.',
                  style: text.bodyLarge),
            if (controller.habits.isNotEmpty && visible.isEmpty)
              Text('Add a tiny step to a habit to see it on a low-energy day.',
                  style: text.bodyMedium),
            for (final h in visible) ...[
              HabitTile(
                controller: controller,
                habit: h,
                tinyOnly: low,
              ),
              const SizedBox(height: Spacing.md),
            ],
          ],
        );
      },
    );
  }
}
