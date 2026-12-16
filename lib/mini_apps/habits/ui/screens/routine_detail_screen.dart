import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/routine_rules.dart';
import '../../logic/routines_controller.dart';
import '../widgets/name_dialog.dart';
import '../widgets/routine_step_row.dart';

class RoutineDetailScreen extends StatefulWidget {
  const RoutineDetailScreen({
    super.key,
    required this.controller,
    required this.routineId,
  });

  final RoutinesController controller;
  final int routineId;

  @override
  State<RoutineDetailScreen> createState() => _RoutineDetailScreenState();
}

class _RoutineDetailScreenState extends State<RoutineDetailScreen> {
  Future<void> _addStep() async {
    final text = await showTextInputDialog(
      context,
      title: 'New step',
      label: 'Step text',
      maxLength: stepTextMax,
    );
    if (text == null || !mounted) return;
    final ok = await widget.controller.addStep(widget.routineId, text);
    if (ok || !mounted) return;
    final routine = widget.controller.routine(widget.routineId);
    final full = routine != null && !canAddStep(routine);
    final message = full
        ? 'A routine can have up to $maxRoutineSteps steps.'
        : 'Write a step with $stepTextMax characters or fewer.';
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final routine = widget.controller.routine(widget.routineId);
          if (routine == null) return const SizedBox.shrink();
          final ticks = widget.controller.ticksFor();
          final done = isRoutineDone(routine, ticks);
          return ListView(
            padding: const EdgeInsets.all(Spacing.screen),
            children: [
              Text(routine.name, style: text.headlineSmall),
              const SizedBox(height: Spacing.sm),
              Text(
                done ? 'Done for today.' : 'Tick each step as you go.',
                style: text.bodyLarge,
              ),
              const SizedBox(height: Spacing.md),
              for (var i = 0; i < routine.steps.length; i++)
                RoutineStepRow(
                  controller: widget.controller,
                  routineId: routine.id,
                  step: routine.steps[i],
                  index: i,
                  total: routine.steps.length,
                  ticked: ticks.contains(routine.steps[i].id),
                ),
              const SizedBox(height: Spacing.md),
              OutlinedButton.icon(
                onPressed: canAddStep(routine) ? _addStep : null,
                icon: const Icon(Icons.add),
                label: const Text('Add step'),
              ),
            ],
          );
        },
      ),
    );
  }
}
