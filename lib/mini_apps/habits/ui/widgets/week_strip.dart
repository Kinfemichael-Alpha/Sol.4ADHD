import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/habits_controller.dart';

/// The last 7 days of one habit, with a neutral mark for rest days.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.controller,
    required this.habitId,
  });

  final HabitsController controller;
  final int habitId;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final days = controller.weekDays();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (final day in days)
              Tooltip(
                message: _label(day),
                child: Container(
                  width: 20,
                  height: 20,
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: _color(day, scheme),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: Spacing.xs),
        Text('Grey day: skipped', style: text.bodySmall),
      ],
    );
  }

  String _label(DateTime day) {
    if (controller.isRest(habitId, day)) return 'Rest day';
    return controller.isActive(habitId, day) ? 'Active' : 'skipped';
  }

  Color _color(DateTime day, ColorScheme scheme) {
    if (controller.isRest(habitId, day)) return scheme.tertiary;
    return controller.isActive(habitId, day)
        ? scheme.primary
        : scheme.outlineVariant;
  }
}
