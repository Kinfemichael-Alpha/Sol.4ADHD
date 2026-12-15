import '../data/habit.dart';
import '../data/habit_log_entry.dart';

const habitNameMax = 60;

/// Returns the trimmed name, or null when it is empty or too long.
String? cleanHabitName(String raw) {
  final clean = raw.trim();
  if (clean.isEmpty || clean.length > habitNameMax) return null;
  return clean;
}

class HabitDeleteUndo {
  const HabitDeleteUndo({
    required this.habit,
    required this.entries,
    required this.index,
  });

  final Habit habit;
  final List<HabitLogEntry> entries;
  final int index;
}

class HabitEditResult {
  const HabitEditResult(this.habits, this.log, this.undo);

  final List<Habit> habits;
  final List<HabitLogEntry> log;
  final HabitDeleteUndo? undo;
}

List<Habit> renameIn(List<Habit> habits, int id, String name, {String? tiny}) {
  return [
    for (final h in habits)
      if (h.id == id) h.copyWith(name: name, tiny: tiny?.trim()) else h,
  ];
}

HabitEditResult? deleteHabit(
  List<Habit> habits,
  List<HabitLogEntry> log,
  int id,
) {
  final index = habits.indexWhere((h) => h.id == id);
  if (index < 0) return null;
  final habit = habits[index];
  final entries = [for (final e in log) if (e.habitId == id) e];
  final nextHabits = [...habits]..removeAt(index);
  final nextLog = [for (final e in log) if (e.habitId != id) e];
  final undo = HabitDeleteUndo(habit: habit, entries: entries, index: index);
  return HabitEditResult(nextHabits, nextLog, undo);
}

HabitEditResult restoreHabit(
  List<Habit> habits,
  List<HabitLogEntry> log,
  HabitDeleteUndo undo,
) {
  if (habits.any((h) => h.id == undo.habit.id)) {
    return HabitEditResult(habits, log, undo);
  }
  final nextHabits = [...habits]
    ..insert(undo.index.clamp(0, habits.length), undo.habit);
  return HabitEditResult(nextHabits, [...log, ...undo.entries], undo);
}
