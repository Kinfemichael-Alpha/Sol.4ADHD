import '../data/reminder.dart';
import '../data/reminder_scheduler.dart';

const nudgeGaps = [Duration.zero, Duration(minutes: 5), Duration(minutes: 10)];

List<Ping> buildPings(Reminder reminder, DateTime now) {
  final titles = ['Time for this', 'Still on your list', 'One last nudge'];
  final bodies = [
    reminder.text,
    reminder.text,
    '${reminder.text}. If it can wait, tap Tomorrow.',
  ];
  return [
    for (var level = 0; level < nudgeGaps.length; level++)
      if (reminder.due.add(nudgeGaps[level]).isAfter(now))
        Ping(
          level: level,
          at: reminder.due.add(nudgeGaps[level]),
          title: titles[level],
          body: bodies[level],
        ),
  ];
}
