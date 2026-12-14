import '../data/reminder.dart';
import '../data/reminder_scheduler.dart';
import 'reminder_tone.dart';

const nudgeGaps = [Duration.zero, Duration(minutes: 5), Duration(minutes: 10)];

List<Ping> buildPings(
  Reminder reminder,
  DateTime now, {
  ReminderTone tone = ReminderTone.gentle,
}) {
  final titles = tone.titles;
  final dueAt = _clock(reminder.due);
  final bodies = [
    reminder.text,
    '${reminder.text} (due at $dueAt)',
    '${reminder.text} (due at $dueAt). ${tone.tail}',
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

String _clock(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
