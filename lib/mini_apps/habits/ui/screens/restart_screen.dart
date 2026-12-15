import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/undo_snack.dart';
import '../../data/habit.dart';
import '../../logic/habits_controller.dart';

class RestartScreen extends StatelessWidget {
  const RestartScreen({
    super.key,
    required this.controller,
    required this.habit,
  });

  final HabitsController controller;
  final Habit habit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final h = controller.habits.firstWhere(
              (x) => x.id == habit.id,
              orElse: () => habit,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Every day is a new start.', style: text.headlineSmall),
                const SizedBox(height: Spacing.lg),
                Text(h.name, style: text.titleLarge),
                if (h.tiny.isNotEmpty) ...[
                  const SizedBox(height: Spacing.sm),
                  Text('First step: ${h.tiny}', style: text.bodyLarge),
                ],
                const SizedBox(height: Spacing.lg),
                FilledButton(
                  onPressed: () => _doTinyStep(context, h),
                  child: const Text('Do the tiny step'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _doTinyStep(BuildContext context, Habit h) async {
    final undo = await controller.markDone(h.id);
    if (undo == null || !context.mounted) return;
    showUndoSnack(context, '${h.name} marked done.', () {
      controller.restore(undo);
    });
  }
}
