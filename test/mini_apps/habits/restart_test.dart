import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/ui/screens/restart_screen.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habit_tile.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  Future<HabitsController> controllerWith(List<int> doneDaysAgo) async {
    final c =
        HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await c.add('Read', tiny: 'Read 1 page');
    final id = c.habits.single.id;
    for (final d in doneDaysAgo) {
      await c.markDone(id, date: now.subtract(Duration(days: d)));
    }
    return c;
  }

  Future<void> pumpTile(WidgetTester tester, HabitsController c) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: HabitTile(controller: c, habit: c.habits.single)),
    ));
  }

  testWidgets('Start today shows only when best > 0 and streak is 0',
      (tester) async {
    await pumpTile(tester, await controllerWith([5, 4, 3]));
    expect(find.text('Start today'), findsOneWidget);

    await pumpTile(tester, await controllerWith([]));
    expect(find.text('Start today'), findsNothing);

    await pumpTile(tester, await controllerWith([2, 1, 0]));
    expect(find.text('Start today'), findsNothing);
  });

  testWidgets('Start today opens the calm restart screen', (tester) async {
    final c = await controllerWith([5, 4, 3]);
    await pumpTile(tester, c);
    await tester.tap(find.text('Start today'));
    await tester.pumpAndSettle();

    final screen = find.byType(RestartScreen);
    expect(screen, findsOneWidget);
    expect(find.text('Every day is a new start.'), findsOneWidget);
    expect(find.descendant(of: screen, matching: find.text('Read')),
        findsOneWidget);
    expect(find.descendant(of: screen, matching: find.textContaining('Read 1 page')),
        findsOneWidget);
    expect(find.text('Do the tiny step'), findsOneWidget);
    final texts =
        tester.widgetList<Text>(find.byType(Text)).map((t) => t.data ?? '');
    for (final text in texts) {
      expect(text.toLowerCase(), isNot(contains('missed')));
      expect(text, isNot(matches(RegExp(r'\b\d+\s*days?\b', caseSensitive: false))));
    }
  });

  testWidgets('Do the tiny step marks today done and shows undo',
      (tester) async {
    final c = await controllerWith([5, 3]);
    final id = c.habits.single.id;
    await pumpTile(tester, c);
    await tester.tap(find.text('Start today'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Do the tiny step'));
    await tester.pumpAndSettle();

    expect(c.isActive(id, now), isTrue);
    expect(find.text('Read marked done.'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
  });
}
