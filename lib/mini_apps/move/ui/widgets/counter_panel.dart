import 'package:material_ui/material_ui.dart';

import '../../logic/move_counter.dart';
import '../../logic/move_session.dart';

class CounterPanel extends StatelessWidget {
  const CounterPanel({
    super.key,
    required this.counter,
    required this.session,
  });

  final MoveCounter counter;
  final MoveSession session;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final value = session.unit == MoveGoalUnit.minutes
        ? counter.clockText
        : '${counter.count}';
    final label = session.unit == MoveGoalUnit.minutes
        ? 'Time left'
        : 'Count';
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: text.bodyMedium),
        const SizedBox(height: 8),
        Text(value, style: text.displayMedium),
      ],
    );
  }
}
