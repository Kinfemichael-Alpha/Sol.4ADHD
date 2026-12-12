import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/wins_controller.dart';

class DayWinsSection extends StatelessWidget {
  const DayWinsSection({super.key, required this.day, required this.controller});

  final DateTime day;
  final WinsController controller;

  @override
  Widget build(BuildContext context) {
    final wins = controller.winsForDay(day);
    final label =
        '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.sm),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        if (wins.isEmpty) const Text('No wins') else for (final w in wins) Text('• ${w.text}'),
      ]),
    );
  }
}
