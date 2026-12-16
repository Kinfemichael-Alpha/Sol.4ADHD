import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/move_focus_timer.dart';

class MoveFocusRunningView extends StatelessWidget {
  const MoveFocusRunningView({super.key, required this.timer});

  final MoveFocusTimer timer;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(timer.clockText, style: Theme.of(context).textTheme.displayLarge),
          if (timer.task.isNotEmpty) ...[
            const SizedBox(height: Spacing.md),
            Text(timer.task, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}
