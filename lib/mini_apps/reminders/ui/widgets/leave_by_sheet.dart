import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../logic/leave_by.dart';

String _clock(BuildContext context, DateTime t) =>
    TimeOfDay.fromDateTime(t).format(context);

/// Asks for prep and travel time, returns when to start getting ready.
Future<DateTime?> showLeaveBySheet(BuildContext context, DateTime event) {
  return showModalBottomSheet<DateTime>(
    context: context,
    builder: (_) => LeaveBySheet(event: event),
  );
}

class LeaveBySheet extends StatefulWidget {
  const LeaveBySheet({super.key, required this.event});

  final DateTime event;

  @override
  State<LeaveBySheet> createState() => _LeaveBySheetState();
}

class _LeaveBySheetState extends State<LeaveBySheet> {
  int _prep = 10;
  int _travel = 20;

  Widget _row(String label, List<int> choices, int value, ValueChanged<int> pick) {
    return Wrap(
      spacing: Spacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(label),
        for (final m in choices)
          ChoiceChip(
            label: Text('$m min'),
            selected: value == m,
            onSelected: (_) => setState(() => pick(m)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final start = leaveBy(widget.event, prep: _prep, travel: _travel);
    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Event at ${_clock(context, widget.event)}'),
          const SizedBox(height: Spacing.md),
          _row('Getting ready', prepChoices, _prep, (m) => _prep = m),
          const SizedBox(height: Spacing.sm),
          _row('Travel', travelChoices, _travel, (m) => _travel = m),
          const SizedBox(height: Spacing.lg),
          Text('Start getting ready at ${_clock(context, start)}'),
          const SizedBox(height: Spacing.md),
          SunButton(
            label: 'Remind me then',
            onPressed: () => Navigator.pop(context, start),
          ),
        ],
      ),
    );
  }
}
