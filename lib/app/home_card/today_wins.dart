import '../../mini_apps/habits/data/habit_log_entry.dart';
import '../../mini_apps/reminders/data/reminder.dart';

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Number of habits finished today (done or tiny) plus reminders done today.
int todayWinCount(List<HabitLogEntry> log, List<Reminder> reminders, DateTime now) {
  final habits = <int>{
    for (final e in log)
      if (_sameDay(e.date, now) && (e.status == 'done' || e.status == 'tiny')) e.habitId,
  };
  final done = reminders.where((r) => r.done && _sameDay(r.due, now)).length;
  return habits.length + done;
}

/// A short, kind line. Null when nothing is finished yet: no nagging.
String? todayWinsLine(int count) {
  if (count <= 0) return null;
  return count == 1 ? 'Today you finished 1 thing. Nice.' : 'Today you finished $count things. Nice.';
}
