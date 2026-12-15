import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habit_tile.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  Future<HabitsController> pumpTile(WidgetTester tester) async {
    final controller =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await controller.add('Read');
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: HabitTile(controller: controller, habit: controller.habits.single),
      ),
    ));
    return controller;
  }

  testWidgets('edit icon opens the dialog and saves a new name',
      (tester) async {
    final controller = await pumpTile(tester);

    await tester.tap(find.byTooltip('Edit habit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit habit'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Walk');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(controller.habits.single.name, 'Walk');
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: HabitTile(controller: controller, habit: controller.habits.single),
      ),
    ));
    expect(find.text('Walk'), findsOneWidget);
  });

  testWidgets('empty name shows an error and does not save', (tester) async {
    final controller = await pumpTile(tester);

    await tester.tap(find.byTooltip('Edit habit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '   ');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Name cannot be empty.'), findsOneWidget);
    expect(controller.habits.single.name, 'Read');
  });

  testWidgets('delete asks first, then Undo restores the habit',
      (tester) async {
    final controller = await pumpTile(tester);
    await controller.markDone(controller.habits.single.id);

    await tester.tap(find.byTooltip('Edit habit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this habit?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(controller.habits, isEmpty);
    expect(controller.log, isEmpty);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(controller.habits.single.name, 'Read');
    expect(controller.log.length, 1);
  });
}
