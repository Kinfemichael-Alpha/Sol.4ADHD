import '../../mini_apps/habits/data/habit_log_entry.dart';
import '../../mini_apps/move/data/move_session.dart';
import '../../mini_apps/wins/data/win.dart';

class WeeklySummary {
  const WeeklySummary({
    required this.wins,
    required this.checkIns,
    this.moveSessions = 0,
  });

  final int wins;
  final int checkIns;
  final int moveSessions;
}

const countedHabitStatuses = {'done', 'tiny'};

WeeklySummary summarizeWeek({
  required List<Win> wins,
  required List<HabitLogEntry> habitLog,
  List<MoveSession> moveSessions = const [],
  required DateTime today,
}) {
  final end = Win.dateOnly(today);
  final start = end.subtract(const Duration(days: 6));
  bool inWeek(DateTime d) {
    final day = Win.dateOnly(d);
    return !day.isBefore(start) && !day.isAfter(end);
  }

  final weekWins = wins.where((w) => inWeek(w.day)).length;
  final checkIns = habitLog
      .where((e) => inWeek(e.date) && countedHabitStatuses.contains(e.status))
      .length;
  return WeeklySummary(
    wins: weekWins,
    checkIns: checkIns,
    moveSessions: moveSessions.where((m) => inWeek(m.day)).length,
  );
}
