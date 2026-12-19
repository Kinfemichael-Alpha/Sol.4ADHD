import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/work_together_session.dart';

class WorkTogetherSetup extends StatefulWidget {
  const WorkTogetherSetup({
    super.key,
    required this.onStart,
    required this.onBack,
  });

  final void Function(String task, int minutes) onStart;
  final VoidCallback onBack;

  @override
  State<WorkTogetherSetup> createState() => _WorkTogetherSetupState();
}

class _WorkTogetherSetupState extends State<WorkTogetherSetup> {
  final _task = TextEditingController();
  int _minutes = WorkTogetherSession.lengths.first;

  @override
  void dispose() {
    _task.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        const Text(
          'A steady timeline to work alongside. Tick the moments you '
          'like; skipping them is fine.',
        ),
        const SizedBox(height: Spacing.lg),
        TextField(
          controller: _task,
          maxLength: 100,
          decoration: const InputDecoration(
            labelText: 'What are you working on? (optional)',
            counterText: '',
          ),
        ),
        const SizedBox(height: Spacing.lg),
        Wrap(
          spacing: Spacing.sm,
          children: [
            for (final minutes in WorkTogetherSession.lengths)
              ChoiceChip(
                label: Text('$minutes min'),
                selected: _minutes == minutes,
                materialTapTargetSize: MaterialTapTargetSize.padded,
                onSelected: (_) => setState(() => _minutes = minutes),
              ),
          ],
        ),
        const SizedBox(height: Spacing.lg),
        FilledButton(
          onPressed: () => widget.onStart(_task.text, _minutes),
          child: const Text('Start'),
        ),
        TextButton(onPressed: widget.onBack, child: const Text('Back to Move')),
      ],
    );
  }
}
