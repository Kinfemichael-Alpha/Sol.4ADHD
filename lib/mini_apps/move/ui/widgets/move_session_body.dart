import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../logic/move_controller.dart';
import '../../logic/move_session.dart';
import 'counter_panel.dart';
import 'move_best_line.dart';
import 'move_finished_view.dart';
import 'move_setup.dart';

class MoveSessionBody extends StatelessWidget {
  const MoveSessionBody({
    super.key,
    required this.controller,
    required this.goalController,
    required this.onFinish,
    required this.onJustStart,
    required this.onFocus,
    required this.onWorkTogether,
    required this.onCamera,
    required this.onShowFormTips,
  });

  final MoveController controller;
  final TextEditingController goalController;
  final Future<void> Function() onFinish;
  final VoidCallback onJustStart;
  final VoidCallback onFocus;
  final VoidCallback onWorkTogether;
  final VoidCallback onCamera;
  final VoidCallback onShowFormTips;

  Future<void> _setGoal(String value) async {
    final goal = int.tryParse(value);
    if (goal != null) await controller.setGoal(goal);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.session.status == MoveSessionStatus.finished) {
          return MoveFinishedView(
            onReset: controller.reset,
            subtitle: controller.backgroundCutoffReached
                ? 'Plank ended after more than 10 minutes away. '
                    'Last saved time: ${controller.counter.elapsedClockText}.'
                : null,
          );
        }
        final timed = controller.session.unit == MoveGoalUnit.minutes;
        return ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            MoveSetup(
              exercise: controller.session.exercise,
              timed: timed,
              controller: goalController,
              onExercise: (exercise) async {
                await controller.selectExercise(exercise);
                goalController.text = '10';
              },
              onChanged: _setGoal,
              onShowFormTips: onShowFormTips,
            ),
            MoveBestLine(
              exercise: controller.session.exercise,
              best: controller.results.bestOf(controller.session.exercise),
            ),
            const SizedBox(height: Spacing.xl),
            CounterPanel(counter: controller.counter, session: controller.session),
            const SizedBox(height: Spacing.xl),
            if (timed)
              SunButton(
                label: controller.counter.running ? 'Pause' : 'Start',
                onPressed: controller.counter.running
                    ? controller.pause
                    : controller.start,
              )
            else
              SunButton(label: '+1', onPressed: controller.increment),
            const SizedBox(height: Spacing.sm),
            OutlinedButton(
              onPressed: controller.undo,
              child: const Text('Undo'),
            ),
            const SizedBox(height: Spacing.sm),
            if (controller.session.exercise == MoveExercise.pushUp) ...[
              OutlinedButton(
                onPressed: onCamera,
                child: const Text('Count with camera (beta)'),
              ),
              const SizedBox(height: Spacing.sm),
            ],
            OutlinedButton(
              onPressed: onJustStart,
              child: const Text('Just 2 minutes'),
            ),
            const SizedBox(height: Spacing.sm),
            OutlinedButton(
              onPressed: onFocus,
              child: const Text('Focus'),
            ),
            const SizedBox(height: Spacing.sm),
            OutlinedButton(
              onPressed: onWorkTogether,
              child: const Text('Work together'),
            ),
            const SizedBox(height: Spacing.sm),
            TextButton(onPressed: onFinish, child: const Text('Finish')),
          ],
        );
      },
    );
  }
}
