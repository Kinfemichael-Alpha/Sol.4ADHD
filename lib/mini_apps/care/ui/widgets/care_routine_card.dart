import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/care_models.dart';

class CareRoutineCard extends StatelessWidget {
  const CareRoutineCard({
    super.key,
    required this.routine,
    required this.todayCount,
    required this.lastDone,
    required this.onToggle,
    required this.onDone,
  });

  final CareRoutine routine;
  final int todayCount;
  final DateTime? lastDone;
  final ValueChanged<bool> onToggle;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final sub = lastDone == null
        ? 'Not done yet'
        : 'Last: ${_fmt(lastDone!)} · today $todayCount';
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(routine.name, style: text.titleMedium)),
            Switch(value: routine.enabled, onChanged: onToggle),
          ]),
          Text(sub, style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          FilledButton.tonal(
            onPressed: onDone,
            child: const Text('I did it'),
          ),
        ]),
      ),
    );
  }

  String _fmt(DateTime d) {
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}
