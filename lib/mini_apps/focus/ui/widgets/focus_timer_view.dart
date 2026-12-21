import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/focus_timer_controller.dart';

class FocusTimerView extends StatelessWidget {
  const FocusTimerView({
    super.key,
    required this.controller,
    required this.onToggle,
    required this.onReset,
    required this.onSelect,
  });

  final FocusTimerController controller;
  final VoidCallback onToggle;
  final VoidCallback onReset;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(children: [
      Text(controller.clock, style: text.displayLarge),
      const SizedBox(height: Spacing.sm),
      LinearProgressIndicator(value: controller.fraction),
      const SizedBox(height: Spacing.md),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final minutes in const [5, 15, 25]) ...[
            OutlinedButton(
              onPressed: () => onSelect(minutes),
              child: Text('$minutes min'),
            ),
            const SizedBox(width: Spacing.sm),
          ],
        ],
      ),
      const SizedBox(height: Spacing.sm),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FilledButton(
            onPressed: controller.finished ? null : onToggle,
            child: Text(controller.running ? 'Pause' : 'Start'),
          ),
          const SizedBox(width: Spacing.sm),
          OutlinedButton(onPressed: onReset, child: const Text('Reset')),
        ],
      ),
    ]);
  }
}
