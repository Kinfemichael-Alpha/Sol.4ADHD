import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('adds a habit and persists it', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read 10 pages', tiny: 'Read 1 page');
    expect(controller.habits.single.name, 'Read 10 pages');
    expect(controller.habits.single.tiny, 'Read 1 page');
    final reloaded = HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.habits.single.name, 'Read 10 pages');
    expect(reloaded.habits.single.tiny, 'Read 1 page');
  });

  test('empty name is ignored', () async {
    final controller = HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('   ', tiny: 'x');
    expect(controller.habits, isEmpty);
  });

  test('streak counts consecutive days', () async {
    final store = MemoryStore();
    var clock = now;
    final controller = HabitsController(HabitRepository(store), clock: () => clock);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markDone(id, date: now.subtract(const Duration(days: 1)));
    await controller.markDone(id, date: now);
    expect(controller.streak(id), 2);
    clock = now.add(const Duration(days: 1));
    expect(controller.streak(id), 2);
    await controller.markDone(id, date: clock);
    expect(controller.streak(id), 3);
  });

  test('freeze preserves the streak', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markDone(id, date: now.subtract(const Duration(days: 2)));
    expect(await controller.useFreeze(id, date: now.subtract(const Duration(days: 1))), isTrue);
    await controller.markDone(id, date: now);
    expect(controller.streak(id), 3);
  });

  test('freeze is allowed only once per week', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    expect(await controller.useFreeze(id, date: now.subtract(const Duration(days: 1))), isTrue);
    expect(await controller.useFreeze(id, date: now), isFalse);
    expect(controller.canFreeze(id, date: now), isFalse);
  });

  test('week view marks active days', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markTiny(id, date: now);
    final view = controller.weekView(id);
    expect(view.last, isTrue);
    expect(controller.weekDays().length, 7);
  });

  test('marking tiny is persisted', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markTiny(id);
    final reloaded = HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.weekView(id).last, isTrue);
  });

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