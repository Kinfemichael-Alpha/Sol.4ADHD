import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/reminder_tone.dart';

class ReminderTonePicker extends StatelessWidget {
  const ReminderTonePicker({super.key, required this.tone, required this.onChanged});

  final ReminderTone tone;
  final ValueChanged<ReminderTone> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
      child: SegmentedButton<ReminderTone>(
        segments: [
          for (final t in ReminderTone.values) ButtonSegment(value: t, label: Text(t.label)),
        ],
        selected: {tone},
        onSelectionChanged: (s) => onChanged(s.first),
      ),
    );
  }
}
