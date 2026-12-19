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

  int get total => wins + checkIns + moveSessions;

  /// One plain sentence for the top of the review. Never compares with
  /// anyone else and never judges a low week.
  String get sentence {
    if (total == 0) return 'Nothing logged yet this week. One small step is enough to start.';
    final parts = [
      if (wins > 0) '$wins ${wins == 1 ? 'win' : 'wins'}',
      if (checkIns > 0) '$checkIns habit ${checkIns == 1 ? 'check-in' : 'check-ins'}',
      if (moveSessions > 0) '$moveSessions Move ${moveSessions == 1 ? 'session' : 'sessions'}',
    ];
    return 'This week you logged ${_join(parts)}.';
  }
}

String _join(List<String> parts) {
  if (parts.length == 1) return parts.first;
  return '${parts.sublist(0, parts.length - 1).join(', ')} and ${parts.last}';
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
