import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/park_thought_button.dart';
import '../../logic/move_focus_timer.dart';
import '../../logic/spoken_remaining.dart';

class MoveFocusRunningView extends StatelessWidget {
  const MoveFocusRunningView({super.key, required this.timer});

  final MoveFocusTimer timer;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: spokenRemaining(Duration(seconds: timer.remainingSeconds)),
            excludeSemantics: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(timer.clockText, style: Theme.of(context).textTheme.displayLarge),
                Text(spokenRemaining(Duration(seconds: timer.remainingSeconds))),
              ],
            ),
          ),
          if (timer.task.isNotEmpty) ...[
            const SizedBox(height: Spacing.md),
            Text(timer.task, textAlign: TextAlign.center),
          ],
          const ParkThoughtButton(),
        ],
      ),
    );
  }
}
