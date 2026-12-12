import '../data/habit.dart';
import '../data/habit_log_entry.dart';

List<Habit> planMorning(
  List<Habit> habits,
  List<HabitLogEntry> log, [
  int limit = 3,
]) {
  final doneToday = <int>{
    for (final e in log)
      if (e.status == 'done' || e.status == 'tiny' || e.status == 'freeze')
        e.habitId,
  };
  final planned = <Habit>[];
  for (final habit in habits) {
    if (doneToday.contains(habit.id)) continue;
    planned.add(habit);
    if (planned.length >= limit) break;
  }
  return planned;
}

// Aliases for callers using other common names.
List<Habit> morningPlan(List<Habit> habits, List<HabitLogEntry> log, [int limit = 3]) =>
    planMorning(habits, log, limit);

List<Habit> planMorningCheckin(
  List<Habit> habits,
  List<HabitLogEntry> log, {
  int limit = 3,
}) =>
    planMorning(habits, log, limit);

class CheckinPlanner {
  static List<Habit> plan(
    List<Habit> habits,
    List<HabitLogEntry> log, [
    int limit = 3,
  ]) =>
      planMorning(habits, log, limit);
}
