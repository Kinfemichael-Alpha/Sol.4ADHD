import '../data/habit.dart';
import '../data/habit_log_entry.dart';
import 'habit_log_rules.dart';
import 'streak_stats.dart';

/// Stored best streak of one habit, or 0 when the habit is not found.
int storedBest(List<Habit> habits, int habitId) {
  for (final h in habits) {
    if (h.id == habitId) return h.best;
  }
  return 0;
}

/// Fills a missing stored best streak from the log (old data has 0).
///
/// It never lowers a stored value. Returns the same list when nothing changes.
List<Habit> withBestFromLog(List<Habit> habits, List<HabitLogEntry> log) {
  var changed = false;
  final next = <Habit>[];
  for (final h in habits) {
    final fromLog = bestStreakFrom(activeDaysFor(log, h.id));
    if (fromLog > h.best) {
      next.add(h.withBest(fromLog));
      changed = true;
    } else {
      next.add(h);
    }
  }
  return changed ? next : habits;
}

/// Sets the stored best streak of one habit to the best run in the log.
///
/// Used after a new mark or an undo. Returns the same list when nothing changes.
List<Habit> withExactBest(
  List<Habit> habits,
  List<HabitLogEntry> log,
  int habitId,
) {
  final best = bestStreakFrom(activeDaysFor(log, habitId));
  var changed = false;
  final next = [
    for (final h in habits)
      if (h.id == habitId && h.best != best)
        (() {
          changed = true;
          return h.withBest(best);
        })()
      else
        h,
  ];
  return changed ? next : habits;
}
