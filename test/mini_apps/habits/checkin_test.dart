import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/checkin_repository.dart';
import 'package:solnest/mini_apps/habits/data/habit.dart';
import 'package:solnest/mini_apps/habits/data/habit_log_entry.dart';
import 'package:solnest/mini_apps/habits/logic/checkin_planner.dart';
import 'package:solnest/mini_apps/habits/logic/evening_review.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('planner picks at most 3 and skips done habits', () {
    final habits = [
      const Habit(id: 1, name: 'A', tiny: ''),
      const Habit(id: 2, name: 'B', tiny: ''),
      const Habit(id: 3, name: 'C', tiny: ''),
      const Habit(id: 4, name: 'D', tiny: ''),
    ];
    final log = [
      HabitLogEntry(habitId: 2, date: now, status: 'done'),
    ];
    final planned = planMorning(habits, log, 3);
    expect(planned, hasLength(3));
    expect(planned.map((h) => h.id), isNot(contains(2)));
  });

  test('review shows all four statuses correctly', () {
    final habits = [
      const Habit(id: 1, name: 'A', tiny: ''),
      const Habit(id: 2, name: 'B', tiny: ''),
      const Habit(id: 3, name: 'C', tiny: ''),
      const Habit(id: 4, name: 'D', tiny: ''),
    ];
    final log = [
      HabitLogEntry(habitId: 1, date: now, status: 'done'),
      HabitLogEntry(habitId: 2, date: now, status: 'tiny'),
      HabitLogEntry(habitId: 3, date: now, status: 'freeze'),
    ];
    final review = eveningReview(habits, log, now);
    expect(review.map((r) => r.status).toList(),
        ['done', 'tiny', 'freeze', 'skipped']);
  });

  test('an empty day is skipped, and old missed entries stay neutral', () {
    final habits = [
      const Habit(id: 1, name: 'A', tiny: ''),
      const Habit(id: 2, name: 'B', tiny: ''),
    ];
    final log = [
      HabitLogEntry(habitId: 2, date: now, status: 'missed'),
    ];
    final review = eveningReview(habits, log, now);
    expect(review.map((r) => r.status).toList(), ['skipped', 'skipped']);
    expect(review.any((r) => r.status == 'missed'), isFalse);
  });

  test('check-in is saved once per day', () async {
    final store = MemoryStore();
    final repo = CheckinRepository(store);
    expect(await repo.markMorning(now), isTrue);
    expect(await repo.markMorning(now), isFalse);
    expect(await repo.lastMorning(), DateTime(now.year, now.month, now.day));
    final nextDay = now.add(const Duration(days: 1));
    expect(await repo.markMorning(nextDay), isTrue);
  });
}
