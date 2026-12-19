import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/work_together_session.dart';

/// Running view: the clock and a horizontal row of optional checkpoints.
class WorkTogetherTimeline extends StatelessWidget {
  const WorkTogetherTimeline({
    super.key,
    required this.session,
    required this.ticked,
    required this.onTick,
    required this.onStop,
  });

  final WorkTogetherSession session;
  final Set<int> ticked;
  final ValueChanged<int> onTick;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Center(child: Text(session.clockText, style: text.displayLarge)),
        if (session.task.isNotEmpty)
          Center(child: Text(session.task, textAlign: TextAlign.center)),
        if (session.finished)
          const Center(child: Text('Time is up. Well done for showing up.')),
        const SizedBox(height: Spacing.xl),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final checkpoint in session.checkpoints)
                Semantics(
                  label:
                      '${checkpoint.minute} minutes, ${checkpoint.label}, ${ticked.contains(checkpoint.minute) ? 'ticked' : 'not yet reached'}',
                  excludeSemantics: true,
                  child: Padding(
                    padding: const EdgeInsets.only(right: Spacing.sm),
                    child: Column(
                      children: [
                        Text('${checkpoint.minute} min'),
                        FilterChip(
                          label: Text(checkpoint.label),
                          selected: ticked.contains(checkpoint.minute),
                          materialTapTargetSize: MaterialTapTargetSize.padded,
                          onSelected: session.isReached(checkpoint)
                              ? (_) => onTick(checkpoint.minute)
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.xl),
        OutlinedButton(
          onPressed: onStop,
          child: Text(session.finished ? 'Done' : 'Stop'),
        ),
      ],
    );
  }
}
