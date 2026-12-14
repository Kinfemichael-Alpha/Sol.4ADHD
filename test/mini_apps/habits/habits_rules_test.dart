import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';


void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('streak resets to 0 when a day is missed without freeze', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markDone(id, date: now.subtract(const Duration(days: 2)));
    expect(controller.streak(id), 0);
  });

  test('freeze can be reused in a new week', () async {
    final monday = DateTime(2026, 12, 7, 10, 0);
    final nextMonday = DateTime(2026, 12, 14, 10, 0);
    final store = MemoryStore();
    var clock = monday;
    final controller = HabitsController(HabitRepository(store), clock: () => clock);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    expect(await controller.useFreeze(id, date: monday), isTrue);
    clock = nextMonday;
    expect(await controller.useFreeze(id, date: nextMonday), isTrue);
  });

  test('tiny mark counts toward streak', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markTiny(id, date: now);
    expect(controller.streak(id), 1);
  });

  test('best streak stays after the current streak breaks', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markDone(id, date: now.subtract(const Duration(days: 5)));
    await controller.markDone(id, date: now.subtract(const Duration(days: 4)));
    await controller.markDone(id, date: now.subtract(const Duration(days: 3)));
    expect(controller.streak(id), 0);
    expect(controller.bestStreak(id), 3);
    await controller.markDone(id, date: now);
    expect(controller.streak(id), 1);
    expect(controller.bestStreak(id), 3);
  });

  test('markDone twice on same day keeps one entry', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markDone(id);
    await controller.markDone(id);
    final log = await HabitRepository(store).loadLog();
    expect(log.where((e) => e.habitId == id && e.status == 'done').length, 1);
  });
}
