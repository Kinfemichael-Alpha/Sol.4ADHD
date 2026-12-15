import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('rename saves the new name', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read', tiny: 'One page');
    final id = controller.habits.single.id;

    expect(await controller.rename(id, '  Walk  '), isTrue);

    final reloaded =
        HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.habits.single.name, 'Walk');
    expect(reloaded.habits.single.tiny, 'One page');
  });

  test('empty and too long names are rejected', () async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Read');
    final id = controller.habits.single.id;

    expect(await controller.rename(id, '   '), isFalse);
    expect(await controller.rename(id, 'a' * 61), isFalse);
    expect(controller.habits.single.name, 'Read');
    expect(await controller.rename(id, 'a' * 60), isTrue);
    expect(controller.habits.single.name.length, 60);
  });

  test('delete removes the habit and its check-ins', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read');
    await controller.add('Walk');
    final id = controller.habits.first.id;
    await controller.markDone(id);
    await controller.markTiny(id, date: now.subtract(const Duration(days: 1)));

    final undo = await controller.delete(id);

    expect(undo, isNotNull);
    expect(controller.habits.map((h) => h.name), ['Walk']);
    expect(controller.log, isEmpty);
    final reloaded =
        HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.habits.map((h) => h.name), ['Walk']);
    expect(reloaded.log, isEmpty);
  });

  test('undo puts the habit and its check-ins back', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read');
    final id = controller.habits.single.id;
    await controller.markDone(id);
    final undo = (await controller.delete(id))!;

    await controller.restoreDeleted(undo);

    expect(controller.habits.single.name, 'Read');
    expect(controller.log.length, 1);
    expect(controller.streak(id), 1);
    final reloaded =
        HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.habits.single.name, 'Read');
    expect(reloaded.log.length, 1);
  });
}
