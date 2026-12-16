import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/routine_repository.dart';
import 'package:solnest/mini_apps/habits/logic/routines_controller.dart';
import 'package:solnest/mini_apps/habits/ui/screens/routine_detail_screen.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  testWidgets('checklist ticks, reorders, adds a step and shows done',
      (tester) async {
    final c =
        RoutinesController(RoutineRepository(MemoryStore()), clock: () => now);
    await c.load();
    final id = (await c.addRoutine('Morning'))!;
    await c.addStep(id, 'Water');
    await c.addStep(id, 'Stretch');
    await tester.pumpWidget(MaterialApp(
      home: RoutineDetailScreen(controller: c, routineId: id),
    ));

    expect(find.text('Tick each step as you go.'), findsOneWidget);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(c.ticksFor(), hasLength(1));
    await tester.tap(find.byType(Checkbox).last);
    await tester.pump();
    expect(find.text('Done for today.'), findsOneWidget);

    await tester.tap(find.byTooltip('Move down').first);
    await tester.pump();
    expect(c.routine(id)!.steps.first.text, 'Stretch');

    await tester.tap(find.text('Add step'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Brush teeth');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Brush teeth'), findsOneWidget);
    expect(c.routine(id)!.steps, hasLength(3));
    expect(find.text('Done for today.'), findsNothing);
  });
}
