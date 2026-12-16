import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/wins_controller.dart';

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

class DayWinsSection extends StatelessWidget {
  const DayWinsSection({super.key, required this.day, required this.controller});

  final DateTime day;
  final WinsController controller;

  @override
  Widget build(BuildContext context) {
    final wins = controller.winsForDay(day);
    final count = wins.length;
    final countLabel = count == 1 ? '1 win' : '$count wins';
    final spoken = '${_weekdays[day.weekday - 1]}, $countLabel';
    final label =
        '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: spoken,
      child: Padding(
        padding: const EdgeInsets.only(bottom: Spacing.sm),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          if (wins.isEmpty) const Text('No wins') else for (final w in wins) Text('• ${w.text}'),
        ]),
      ),
    );
  }
}
