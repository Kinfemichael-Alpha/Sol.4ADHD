import 'package:material_ui/material_ui.dart';

import '../../data/habit.dart';
import '../../logic/habits_controller.dart';
import '../screens/restart_screen.dart';

class RestartButton extends StatelessWidget {
  const RestartButton({
    super.key,
    required this.controller,
    required this.habit,
  });

  final HabitsController controller;
  final Habit habit;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => RestartScreen(controller: controller, habit: habit),
        ),
      ),
      child: const Text('Start today'),
    );
  }
}
