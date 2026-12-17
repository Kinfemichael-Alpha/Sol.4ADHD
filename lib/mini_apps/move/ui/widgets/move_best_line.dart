import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/move_session.dart';

/// Shows the user's own best for the chosen exercise, or nothing yet.
class MoveBestLine extends StatelessWidget {
  const MoveBestLine({super.key, required this.exercise, required this.best});

  final MoveExercise exercise;
  final int best;

  String get text {
    if (exercise != MoveExercise.plank) return 'Your best: $best';
    final seconds = (best % 60).toString().padLeft(2, '0');
    return 'Your best: ${best ~/ 60}:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    if (best <= 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.sm),
      child: Text(text),
    );
  }
}
