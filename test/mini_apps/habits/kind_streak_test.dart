import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit.dart';
import 'package:solnest/mini_apps/habits/data/habit_log_entry.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habit_tile.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('best streak is stored with the habit and reloads', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read');
    final id = controller.habits.single.id;
    for (var i = 2; i >= 0; i--) {
      await controller.markDone(id, date: now.subtract(Duration(days: i)));
    }
    expect(controller.bestStreak(id), 3);
    expect(controller.habits.single.best, 3);

    final reloaded =
        HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.habits.single.best, 3);
    expect(reloaded.bestStreak(id), 3);
  });

  test('old habit data without a stored best still loads', () async {
    final store = MemoryStore();
    final repo = HabitRepository(store);
    await store.writeList(
        HabitRepository.itemsKey, ['{"id": 7, "name": "Walk", "tiny": ""}']);
    await repo.saveLog([
      HabitLogEntry(habitId: 7, date: DateTime(2026, 12, 9), status: 'done'),
      HabitLogEntry(habitId: 7, date: DateTime(2026, 12, 10), status: 'done'),
    ]);
    final controller = HabitsController(repo, clock: () => now);
    await controller.load();
    expect(controller.habits.single.name, 'Walk');
    expect(controller.habits.single.best, 2);
    expect(Habit.decode('{"id": 1, "name": "A", "tiny": ""}')!.best, 0);
  });

  test('undo puts the stored best streak back', () async {
    final store = MemoryStore();
    final controller =
        HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Read');
    final id = controller.habits.single.id;
    final undo = (await controller.markDone(id))!;
    expect(controller.bestStreak(id), 1);

    await controller.restore(undo);

    expect(controller.bestStreak(id), 0);
  });

  testWidgets('broken streak shows best streak and a soft restart',
      (tester) async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Read');
    final id = controller.habits.single.id;
    for (var i = 5; i >= 3; i--) {
      await controller.markDone(id, date: now.subtract(Duration(days: i)));
    }
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body:
            HabitTile(controller: controller, habit: controller.habits.single),
      ),
    ));

    expect(find.text('Streak: 0'), findsOneWidget);
    expect(find.text('Best streak: 3'), findsOneWidget);
    expect(find.text('Start again today'), findsOneWidget);
    final texts =
        tester.widgetList<Text>(find.byType(Text)).map((t) => t.data ?? '');
    for (final text in texts) {
      final lower = text.toLowerCase();
      expect(lower, isNot(contains('missed')));
      expect(lower, isNot(contains('failed')));
      expect(lower, isNot(contains('broke')));
      expect(lower, isNot(contains('lost')));
    }
  });

  testWidgets('days without a mark use a neutral skipped marker',
      (tester) async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Read');
    await controller.markDone(controller.habits.single.id);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body:
            HabitTile(controller: controller, habit: controller.habits.single),
      ),
    ));

    expect(find.byTooltip('Active'), findsOneWidget);
    expect(find.byTooltip('skipped'), findsNWidgets(6));
    expect(find.text('Grey day: skipped'), findsOneWidget);
  });
}
