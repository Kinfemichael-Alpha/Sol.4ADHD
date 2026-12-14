import '../data/habit_log_entry.dart';

/// The undo token for a "done" action.
///
/// It keeps the entry that was there before, so the user can go back to it.
class DoneUndo {
  const DoneUndo({
    required this.habitId,
    required this.day,
    required this.previous,
  });

  final int habitId;
  final DateTime day;
  final HabitLogEntry? previous;
}

/// A date with no time part.
DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

bool sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Days with done, tiny or freeze entries count as active.
Set<DateTime> activeDaysFor(List<HabitLogEntry> log, int habitId) => {
      for (final e in log)
        if (e.habitId == habitId &&
            (e.status == 'done' ||
                e.status == 'tiny' ||
                e.status == 'freeze'))
          dayOf(e.date),
    };

bool freezeUsedInWeekOf(List<HabitLogEntry> log, int habitId, DateTime day) {
  final weekStart = day.subtract(Duration(days: day.weekday - 1));
  final weekEnd = weekStart.add(const Duration(days: 7));
  return log.any((e) =>
      e.habitId == habitId &&
      e.status == 'freeze' &&
      !e.date.isBefore(weekStart) &&
      e.date.isBefore(weekEnd));
}

HabitLogEntry? entryFor(List<HabitLogEntry> log, int habitId, DateTime day) {
  for (final e in log) {
    if (e.habitId == habitId && sameDay(e.date, day)) return e;
  }
  return null;
}

/// Replaces the entry of one habit on one day, or removes it when entry is null.
List<HabitLogEntry> replaceDay(
  List<HabitLogEntry> log,
  int habitId,
  DateTime day,
  HabitLogEntry? entry,
) =>
    [
      for (final e in log)
        if (!(e.habitId == habitId && sameDay(e.date, day))) e,
      if (entry != null) entry,
    ];
