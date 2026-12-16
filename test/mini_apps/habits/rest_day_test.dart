import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/habits/data/habit_log_entry.dart';
import 'package:solnest/mini_apps/habits/data/habit_repository.dart';
import 'package:solnest/mini_apps/habits/logic/habits_controller.dart';
import 'package:solnest/mini_apps/habits/logic/rest_day_rules.dart';
import 'package:solnest/mini_apps/habits/ui/widgets/habit_tile.dart';

void main() {
  // Friday, 2026-12-11. Its week is Monday 7 to Sunday 13.
  final now = DateTime(2026, 12, 11, 10, 0);

  Future<HabitsController> makeController() async {
    final c = HabitsController(HabitRepository(MemoryStore()), clock: () => now);
    await c.add('Read');
    return c;
  }

  test('rest day keeps the streak', () async {
    final c = await makeController();
    final id = c.habits.single.id;
    await c.markDone(id, date: now.subtract(const Duration(days: 2)));
    await c.markDone(id, date: now.subtract(const Duration(days: 1)));
    expect(c.streak(id), 2);

    expect(await c.takeRest(id), isTrue);

    final rest = c.log.singleWhere((e) => e.status == 'rest');
    expect(rest.date, DateTime(2026, 12, 11));
    expect(c.streak(id), 3);
  });

  test('rest day can fill an empty yesterday after today is done', () async {
    final c = await makeController();
    final id = c.habits.single.id;
    await c.markDone(id, date: now.subtract(const Duration(days: 3)));
    await c.markDone(id, date: now);
    expect(c.streak(id), 1);

    expect(await c.takeRest(id, date: now.subtract(const Duration(days: 1))),
        isTrue);
    expect(c.streak(id), 2);
  });

  test('second rest day in the same week is rejected', () async {
    final c = await makeController();
    final id = c.habits.single.id;
    expect(await c.takeRest(id, date: DateTime(2026, 12, 9)), isTrue);
    expect(await c.takeRest(id, date: DateTime(2026, 12, 10)), isFalse);

    expect(c.log.where((e) => e.status == 'rest'), hasLength(1));
    expect(c.canTakeRest(id), isFalse);
  });

  test('rest day is not allowed on a day with an entry', () async {
    final c = await makeController();
    final id = c.habits.single.id;
    await c.markDone(id);
    expect(await c.takeRest(id), isFalse);
  });

  test('next rest day is only today or yesterday', () async {
    const habitId = 1;
    final today = DateTime(2026, 12, 11);
    final older = DateTime(2026, 12, 8);
    expect(nextRestDay(const [], habitId, today), today);

    final doneToday = [
      HabitLogEntry(habitId: habitId, date: today, status: 'done')
    ];
    expect(nextRestDay(doneToday, habitId, today), DateTime(2026, 12, 10));
    final doneBoth = [
      HabitLogEntry(habitId: habitId, date: today, status: 'done'),
      HabitLogEntry(
          habitId: habitId, date: DateTime(2026, 12, 10), status: 'done'),
      HabitLogEntry(habitId: habitId, date: older, status: 'done'),
    ];
    expect(nextRestDay(doneBoth, habitId, today), isNull);
    expect(canRestOn(doneBoth, habitId, older), isFalse);
  });

  testWidgets('rest day shows a neutral marker, not "missed"', (tester) async {
    final c = await makeController();
    final id = c.habits.single.id;
    await c.takeRest(id);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: HabitTile(controller: c, habit: c.habits.single)      ),
    ));
    expect(find.byTooltip('Rest day'), findsOneWidget);
    expect(find.text('Streak: 1'), findsOneWidget);
    expect(find.text('Take a rest day'), findsNothing);
    final texts =
        tester.widgetList<Text>(find.byType(Text)).map((t) => t.data ?? '');
    for (final text in texts) {
      expect(text.toLowerCase(), isNot(contains('missed')));
    }
  });

  testWidgets('Take a rest day shows on an empty day and takes it',
      (tester) async {
    final c = await makeController();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ListenableBuilder(
          listenable: c,
          builder: (_, __) =>
              HabitTile(controller: c, habit: c.habits.single),
        ),
      ),
    ));
    expect(find.text('Take a rest day'), findsOneWidget);
    await tester.tap(find.text('Take a rest day'));
    await tester.pump();
    expect(c.log.single.status, 'rest');
    expect(find.text('Take a rest day'), findsNothing);
    expect(find.byTooltip('Rest day'), findsOneWidget);
  });
}
