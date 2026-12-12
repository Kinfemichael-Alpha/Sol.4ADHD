import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/body_double_controller.dart';
import 'partner_avatar.dart';
import 'recent_sessions_list.dart';

class BodyDoubleSetupView extends StatelessWidget {
  const BodyDoubleSetupView({
    super.key,
    required this.controller,
    required this.taskController,
  });

  final BodyDoubleController controller;
  final TextEditingController taskController;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        const PartnerAvatar(size: 80),
        const SizedBox(height: Spacing.lg),
        Text(
          'Working alone is harder. Let\'s do it together.',
          style: text.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Spacing.xl),
        TextField(
          controller: taskController,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'What will you work on?',
            labelText: 'Your task',
          ),
          onChanged: c.setTask,
        ),
        const SizedBox(height: Spacing.lg),
        Text('How long?', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [15, 25, 45, 60, 90].map((m) {
            final selected = c.durationMinutes == m;
            return ChoiceChip(
              label: Text('$m min'),
              selected: selected,
              onSelected: (_) => c.setDuration(m),
              selectedColor: SolnestColors.tintIris,
              labelStyle: TextStyle(
                color: selected ? SolnestColors.ink : null,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: Spacing.xl),
        FilledButton.icon(
          onPressed: c.task.isNotEmpty ? c.startSession : null,
          icon: const Icon(Icons.people_outline),
          label: const Text('Start together'),
          style: FilledButton.styleFrom(
            backgroundColor: SolnestColors.nest,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(Spacing.tap + 8),
          ),
        ),
        if (c.recentSessions.isNotEmpty) ...[
          const SizedBox(height: Spacing.xl),
          Text('Recent sessions', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          RecentSessionsList(sessions: c.recentSessions),
        ],
      ],
    );
  }
}
