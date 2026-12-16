import 'package:material_ui/material_ui.dart';

import '../../data/routine_step.dart';
import '../../logic/routines_controller.dart';

class RoutineStepRow extends StatelessWidget {
  const RoutineStepRow({
    super.key,
    required this.controller,
    required this.routineId,
    required this.step,
    required this.index,
    required this.total,
    required this.ticked,
  });

  final RoutinesController controller;
  final int routineId;
  final RoutineStep step;
  final int index;
  final int total;
  final bool ticked;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: ticked,
          onChanged: (_) => controller.toggleStep(step.id),
        ),
        Expanded(child: Text(step.text)),
        IconButton(
          tooltip: 'Move up',
          onPressed: index == 0
              ? null
              : () => controller.moveStep(routineId, step.id, -1),
          icon: const Icon(Icons.arrow_upward),
        ),
        IconButton(
          tooltip: 'Move down',
          onPressed: index == total - 1
              ? null
              : () => controller.moveStep(routineId, step.id, 1),
          icon: const Icon(Icons.arrow_downward),
        ),
        IconButton(
          tooltip: 'Delete step',
          onPressed: () => controller.deleteStep(routineId, step.id),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }
}
