import '../data/habit.dart';
import '../data/habit_log_entry.dart';

class EveningReviewItem {
  const EveningReviewItem({required this.habit, required this.status});

  final Habit habit;
  final String status;

  int get habitId => habit.id;
  String get habitName => habit.name;
}

List<EveningReviewItem> eveningReview(
  List<Habit> habits,
  List<HabitLogEntry> log, [
  DateTime? today,
]) {
  final byHabit = <int, String>{};
  for (final e in log) {
    if (today != null && !_sameDay(e.date, today)) continue;
    byHabit[e.habitId] = e.status;
  }
  return [
    for (final habit in habits)
      EveningReviewItem(
        habit: habit,
        status: _normalize(byHabit[habit.id]),
      ),
  ];
}

/// Status for a habit day with no finished entry.
///
/// A skipped day is neutral. It is not a failure and gets no penalty.
const skippedStatus = 'skipped';

String _normalize(String? status) {
  if (status == 'done' || status == 'tiny' || status == 'freeze') {
    return status!;
  }
  // Older logs may contain 'missed'; show those as skipped too.
  return skippedStatus;
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

// Aliases for callers using other common names.
List<EveningReviewItem> buildEveningReview(
  List<Habit> habits,
  List<HabitLogEntry> log, [
  DateTime? today,
]) =>
    eveningReview(habits, log, today);

List<EveningReviewItem> eveningCheckinReview(
  List<Habit> habits,
  List<HabitLogEntry> log, [
  DateTime? today,
]) =>
    eveningReview(habits, log, today);

List<String> eveningReviewStatuses(
  List<Habit> habits,
  List<HabitLogEntry> log, [
  DateTime? today,
]) =>
    eveningReview(habits, log, today).map((r) => r.status).toList();
