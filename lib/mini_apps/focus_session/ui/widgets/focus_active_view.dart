import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/focus_phase.dart';
import '../../logic/focus_session_controller.dart';
import 'focus_timer_display.dart';

class FocusActiveView extends StatelessWidget {
  const FocusActiveView({super.key, required this.controller});

  final FocusSessionController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final text = Theme.of(context).textTheme;
    final isWork = c.phase == FocusPhase.working;

    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isWork ? c.currentTask : 'Break time',
            style: text.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.xl),
          FocusTimerDisplay(
            progress: c.progress,
            timeDisplay: c.timeDisplay,
            isWork: isWork,
          ),
          const SizedBox(height: Spacing.xl),
          if (isWork)
            Text(
              'Session ${c.completedInCycle + 1} of ${c.sessionsBeforeLongBreak}',
              style: text.bodyMedium,
            ),
          const SizedBox(height: Spacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!c.isRunning)
                FilledButton.icon(
                  onPressed: c.resume,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Resume'),
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.sun,
                    foregroundColor: SolnestColors.ink,
                  ),
                )
              else
                FilledButton.icon(
                  onPressed: c.pause,
                  icon: const Icon(Icons.pause),
                  label: const Text('Pause'),
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.nest,
                    foregroundColor: Colors.white,
                  ),
                ),
              const SizedBox(width: Spacing.md),
              OutlinedButton.icon(
                onPressed: c.skip,
                icon: const Icon(Icons.skip_next),
                label: Text(isWork ? 'Finish' : 'Skip'),
              ),
              const SizedBox(width: Spacing.md),
              TextButton.icon(
                onPressed: c.stop,
                icon: const Icon(Icons.stop),
                label: const Text('Stop'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
