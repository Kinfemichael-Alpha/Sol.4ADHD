import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/home_card/today_wins.dart';
import 'package:solnest/mini_apps/habits/data/habit_log_entry.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';

void main() {
  final now = DateTime(2026, 12, 20, 21);
  final yesterday = DateTime(2026, 12, 19, 21);

  HabitLogEntry entry(int id, DateTime d, String s) =>
      HabitLogEntry(habitId: id, date: d, status: s);

  test('counts done and tiny habits today, once per habit', () {
    final log = [
      entry(1, now, 'done'),
      entry(1, now, 'done'),
      entry(2, now, 'tiny'),
      entry(3, now, 'skipped'),
      entry(4, yesterday, 'done'),
    ];
    expect(todayWinCount(log, const [], now), 2);
  });

  test('counts reminders done today only', () {
    final reminders = [
      Reminder(id: 1, text: 'a', due: now, done: true),
      Reminder(id: 2, text: 'b', due: now),
      Reminder(id: 3, text: 'c', due: yesterday, done: true),
    ];
    expect(todayWinCount(const [], reminders, now), 1);
  });

  test('line is null at zero and kind otherwise', () {
    expect(todayWinsLine(0), isNull);
    expect(todayWinsLine(1), 'Today you finished 1 thing. Nice.');
    expect(todayWinsLine(3), 'Today you finished 3 things. Nice.');
  });
}
