import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habit_tile.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('mark done returns the previous entry and restore puts it back',
      () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    await controller.markTiny(id);

    final undo = await controller.markDone(id);

    expect(undo, isNotNull);
    expect(undo!.previous?.status, 'tiny');
    expect(controller.log.single.status, 'done');

    await controller.restore(undo);
    expect(controller.log.single.status, 'tiny');
  });

  test('restore saves the previous state', () async {
    final store = MemoryStore();
    final controller = HabitsController(HabitRepository(store), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    final undo = (await controller.markDone(id))!;

    await controller.restore(undo);

    final reloaded = HabitsController(HabitRepository(store), clock: () => now);
    await reloaded.load();
    expect(reloaded.log, isEmpty);
  });

  test('mark done twice on the same day returns null', () async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Habit');
    final id = controller.habits.single.id;
    expect(await controller.markDone(id), isNotNull);
    expect(await controller.markDone(id), isNull);
  });

  testWidgets('done shows a snackbar with Undo and restore works',
      (tester) async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Read');
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: HabitTile(controller: controller, habit: controller.habits.single),
      ),
    ));

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(controller.log, isEmpty);
  });
}
