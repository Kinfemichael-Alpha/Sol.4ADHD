import 'package:material_ui/material_ui.dart';

import '../../logic/move_session.dart';

class MoveSetup extends StatelessWidget {
  const MoveSetup({
    super.key,
    required this.exercise,
    required this.timed,
    required this.controller,
    required this.onExercise,
    required this.onChanged,
    required this.onShowFormTips,
  });

  final MoveExercise exercise;
  final bool timed;
  final TextEditingController controller;
  final ValueChanged<MoveExercise> onExercise;
  final ValueChanged<String> onChanged;
  final VoidCallback onShowFormTips;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButton<MoveExercise>(
          isExpanded: true,
          value: exercise,
          items: MoveExercise.values
              .map((e) => DropdownMenuItem(value: e, child: Text(e.label)))
              .toList(),
          onChanged: (value) {
            if (value != null) onExercise(value);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: timed ? 'Goal in minutes' : 'Goal in repetitions',
          ),
          onChanged: onChanged,
        ),
        if (exercise == MoveExercise.pushUp)
          TextButton(
            onPressed: onShowFormTips,
            child: const Text('How to do it'),
          ),
      ],
    );
  }
}
