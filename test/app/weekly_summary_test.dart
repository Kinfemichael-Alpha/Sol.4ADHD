import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/weekly_review/weekly_summary.dart';
import 'package:solnest/mini_apps/habits/data/habit_log_entry.dart';
import 'package:solnest/mini_apps/move/data/move_session.dart';
import 'package:solnest/mini_apps/wins/data/win.dart';

void main() {
  final today = DateTime(2026, 12, 14, 15);

  test('counts wins and check-ins in the last 7 days only', () {
    final s = summarizeWeek(
      wins: [
        Win(id: 1, text: 'a', day: DateTime(2026, 12, 14)),
        Win(id: 2, text: 'b', day: DateTime(2026, 12, 8)),
        Win(id: 3, text: 'c', day: DateTime(2026, 12, 7)),
      ],
      habitLog: [
        HabitLogEntry(habitId: 1, date: DateTime(2026, 12, 13), status: 'done'),
        HabitLogEntry(habitId: 1, date: DateTime(2026, 12, 12), status: 'tiny'),
        HabitLogEntry(habitId: 1, date: DateTime(2026, 12, 11), status: 'freeze'),
        HabitLogEntry(habitId: 2, date: DateTime(2026, 12, 1), status: 'done'),
      ],
      today: today,
    );
    expect(s.wins, 2);
    expect(s.checkIns, 2);
  });

  test('empty data gives zeros', () {
    final s = summarizeWeek(wins: const [], habitLog: const [], today: today);
    expect(s.wins, 0);
    expect(s.checkIns, 0);
  });

  test('counts Move sessions in the last 7 days only', () {
    final s = summarizeWeek(
      wins: const [],
      habitLog: const [],
      moveSessions: [
        MoveSession(count: 10, day: DateTime(2026, 12, 14)),
        MoveSession(count: 5, day: DateTime(2026, 12, 8)),
        MoveSession(count: 3, day: DateTime(2026, 12, 7)),
        MoveSession(count: 4, day: DateTime(1970)),
      ],
      today: today,
    );
    expect(s.moveSessions, 2);
  });

  test('sentence covers the empty week and lists what happened', () {
    const empty = WeeklySummary(wins: 0, checkIns: 0);
    expect(empty.sentence, startsWith('Nothing logged yet'));
    const one = WeeklySummary(wins: 1, checkIns: 0);
    expect(one.sentence, 'This week you logged 1 win.');
    const many = WeeklySummary(wins: 2, checkIns: 3, moveSessions: 1);
    expect(many.sentence,
        'This week you logged 2 wins, 3 habit check-ins and 1 Move session.');
  });
}
