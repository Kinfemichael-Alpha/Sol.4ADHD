import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/routine_repository.dart';
import 'package:solnest/mini_apps/habits/logic/routines_controller.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('adds steps, reorders them, deletes, and persists', () async {
    final store = MemoryStore();
    final c = RoutinesController(RoutineRepository(store), clock: () => now);
    await c.load();
    final id = (await c.addRoutine('Morning'))!;
    await c.addStep(id, 'Drink water');
    await c.addStep(id, 'Stretch');
    await c.addStep(id, 'Brush teeth');
    final steps = c.routine(id)!.steps;
    expect(steps.map((s) => s.text).toList(),
        ['Drink water', 'Stretch', 'Brush teeth']);

    expect(await c.moveStep(id, steps[2].id, -1), isTrue);
    expect(c.routine(id)!.steps.map((s) => s.text).toList(),
        ['Drink water', 'Brush teeth', 'Stretch']);
    expect(await c.moveStep(id, steps[0].id, -1), isFalse);
    expect(await c.moveStep(id, steps[1].id, 1), isFalse);

    expect(await c.deleteStep(id, steps[1].id), isTrue);
    expect(c.routine(id)!.steps.map((s) => s.text).toList(),
        ['Drink water', 'Brush teeth']);

    final reloaded =
        RoutinesController(RoutineRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.routine(id)!.name, 'Morning');
    expect(reloaded.routine(id)!.steps.map((s) => s.text).toList(),
        ['Drink water', 'Brush teeth']);
    expect(await store.readList('habits.routines'), hasLength(1));

    await reloaded.deleteRoutine(id);
    expect(reloaded.routines, isEmpty);
  });

  test('ticks save for today and routine is done when all ticked', () async {
    final store = MemoryStore();
    var today = now;
    final c = RoutinesController(RoutineRepository(store), clock: () => today);
    await c.load();
    final id = (await c.addRoutine('Evening'))!;
    await c.addStep(id, 'Dim lights');
    await c.addStep(id, 'Read');
    final steps = c.routine(id)!.steps;
    expect(c.isDone(id), isFalse);

    await c.toggleStep(steps[0].id);
    expect(c.isDone(id), isFalse);
    await c.toggleStep(steps[1].id);
    expect(c.isDone(id), isTrue);

    final reloaded =
        RoutinesController(RoutineRepository(store), clock: () => today);
    await reloaded.load();
    expect(reloaded.isDone(id), isTrue);

    today = now.add(const Duration(days: 1));
    expect(reloaded.isDone(id), isFalse);
    expect(reloaded.ticksFor(), isEmpty);
  });

  test('enforces limits: 12 steps, 60 characters, names', () async {
    final c =
        RoutinesController(RoutineRepository(MemoryStore()), clock: () => now);
    await c.load();
    expect(await c.addRoutine('   '), isNull);
    expect(await c.addRoutine('x' * 41), isNull);
    final id = (await c.addRoutine('Morning'))!;
    expect(await c.addStep(id, ''), isFalse);
    expect(await c.addStep(id, 'x' * 61), isFalse);
    expect(await c.addStep(id, 'x' * 60), isTrue);
    for (var i = 1; i < 12; i++) {
      expect(await c.addStep(id, 'Step $i'), isTrue);
    }
    expect(c.routine(id)!.steps, hasLength(12));
    expect(await c.addStep(id, 'One more'), isFalse);
    expect(c.routine(id)!.steps, hasLength(12));
  });

  test('keeps old data and ignores bad routine entries', () async {
    final store = MemoryStore();
    await store.writeList(
        'habits.items', ['{"id": 1, "name": "Read", "tiny": ""}']);
    await store.writeList('habits.routines', ['not json']);
    await store.writeString('habits.routine_ticks', 'not json');
    final c = RoutinesController(RoutineRepository(store), clock: () => now);
    await c.load();
    expect(c.routines, isEmpty);
    expect(await store.readList('habits.items'), hasLength(1));
  });
}
