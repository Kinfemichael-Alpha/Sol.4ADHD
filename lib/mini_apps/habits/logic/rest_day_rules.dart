import '../data/habit_log_entry.dart';
import 'habit_log_rules.dart';

/// Status stored for a gifted rest day.
const restStatus = 'rest';

/// Days that hold a rest entry for one habit.
Set<DateTime> restDaysFor(List<HabitLogEntry> log, int habitId) => {
      for (final e in log)
        if (e.habitId == habitId && e.status == restStatus) dayOf(e.date),
    };

/// True when a rest day was already used in the week that holds [day].
bool restUsedInWeekOf(List<HabitLogEntry> log, int habitId, DateTime day) {
  final weekStart = day.subtract(Duration(days: day.weekday - 1));
  final weekEnd = weekStart.add(const Duration(days: 7));
  return log.any((e) =>
      e.habitId == habitId &&
      e.status == restStatus &&
      !e.date.isBefore(weekStart) &&
      e.date.isBefore(weekEnd));
}

/// A rest day needs an empty day and no rest day in that week yet.
bool canRestOn(List<HabitLogEntry> log, int habitId, DateTime day) =>
    entryFor(log, habitId, day) == null &&
    !restUsedInWeekOf(log, habitId, day);

/// The empty day that "Take a rest day" should use, or null when none.
///
/// Only today and yesterday are offered: the past 2 days.
DateTime? nextRestDay(List<HabitLogEntry> log, int habitId, DateTime today) {
  final t = dayOf(today);
  for (var i = 0; i <= 1; i++) {
    final day = t.subtract(Duration(days: i));
    if (canRestOn(log, habitId, day)) return day;
  }
  return null;
}
