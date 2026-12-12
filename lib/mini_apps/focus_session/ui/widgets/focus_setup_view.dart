import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/focus_session_controller.dart';
import 'focus_duration_chips.dart';
import 'session_history_tile.dart';

class FocusSetupView extends StatelessWidget {
  const FocusSetupView({
    super.key,
    required this.controller,
    required this.taskController,
  });

  final FocusSessionController controller;
  final TextEditingController taskController;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Text('One task. One timer. No multitasking.', style: text.bodyLarge),
        const SizedBox(height: Spacing.xl),
        TextField(
          controller: taskController,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'What are you focusing on?',
            labelText: 'Task',
          ),
          onChanged: c.setTask,
        ),
        const SizedBox(height: Spacing.lg),
        Text('Work duration', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        FocusDurationChips(
          minutes: [15, 25, 45, 60],
          selected: c.workMinutes,
          selectedColor: SolnestColors.sun,
          onSelected: c.setWorkMinutes,
        ),
        const SizedBox(height: Spacing.lg),
        Text('Break duration', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        FocusDurationChips(
          minutes: [5, 10, 15],
          selected: c.breakMinutes,
          selectedColor: SolnestColors.tintMint,
          onSelected: c.setBreakMinutes,
        ),
        const SizedBox(height: Spacing.xl),
        FilledButton.icon(
          onPressed: c.currentTask.isNotEmpty ? c.startWork : null,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Start focus'),
          style: FilledButton.styleFrom(
            backgroundColor: SolnestColors.sun,
            foregroundColor: SolnestColors.ink,
            minimumSize: const Size.fromHeight(Spacing.tap + 8),
          ),
        ),
        if (c.todaySessions.isNotEmpty) ...[
          const SizedBox(height: Spacing.xl),
          Text('Today', style: text.titleMedium),
          Text(
            '${c.todaySessions.length} session${c.todaySessions.length == 1 ? '' : 's'} · ${c.todayFocusMinutes} min focused',
            style: text.bodyMedium,
          ),
          const SizedBox(height: Spacing.sm),
          for (final s in c.todaySessions.reversed)
            SessionHistoryTile(session: s),
        ],
      ],
    );
  }
}
