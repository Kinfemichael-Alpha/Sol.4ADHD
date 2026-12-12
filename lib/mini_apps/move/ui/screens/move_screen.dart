import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../data/move_repository.dart';
import '../../logic/move_controller.dart';
import '../../logic/move_session.dart';
import '../widgets/counter_panel.dart';
import '../widgets/move_finished_view.dart';
import '../widgets/move_setup.dart';
class MoveScreen extends StatefulWidget {
  const MoveScreen({super.key});

  @override
  State<MoveScreen> createState() => _MoveScreenState();
}

class _MoveScreenState extends State<MoveScreen> {
  MoveController? _controller;
  Timer? _ticker;
  final _goal = TextEditingController(text: '10');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    _controller = MoveController(MoveRepository(scope.store));
    _controller!.load();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _controller?.tick(),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _goal.dispose();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final scope = AppScope.of(context);
    await _controller!.finish();
    scope.inbox.send(MiniAppHandoff(
      fromId: 'move',
      toId: 'habits',
      payload: _controller!.session.exercise.handoffPayload,
    ));
  }

  void _setGoal(String value) {
    final goal = int.tryParse(value);
    if (goal != null) _controller!.setGoal(goal);
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text('Move', style: Theme.of(context).textTheme.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (controller.session.status == MoveSessionStatus.finished) {
            return MoveFinishedView(onReset: controller.reset);
          }
          final timed = controller.session.unit == MoveGoalUnit.minutes;
          return ListView(
            padding: const EdgeInsets.all(Spacing.screen),
            children: [
              MoveSetup(
                exercise: controller.session.exercise,
                timed: timed,
                controller: _goal,
                onExercise: (exercise) {
                  controller.selectExercise(exercise);
                  _goal.text = '10';
                },
                onChanged: _setGoal,
              ),
              const SizedBox(height: Spacing.xl),
              CounterPanel(
                counter: controller.counter,
                session: controller.session,
              ),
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
              TextButton(onPressed: _finish, child: const Text('Finish')),
            ],
          );
        },
      ),
    );
  }
}
