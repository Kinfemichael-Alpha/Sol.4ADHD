import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/app/alarm/puzzle_gate.dart';
import 'package:solnest/core/puzzle/alarm_gate.dart';
import 'package:solnest/core/puzzle/puzzle_generator.dart';
import 'package:solnest/core/puzzle/puzzle_kind.dart';
import 'package:solnest/core/puzzle/puzzle_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';

import '../../support/fake_scheduler.dart';

Future<MemoryStore> _store(int level) async {
  final store = MemoryStore();
  await PuzzleSettings(store).setLevel(level);
  await PuzzleSettings(store).setKinds({PuzzleKind.math});
  await ReminderRepository(store).save([
    Reminder(id: 7, text: 'Call Sam', due: DateTime(2026, 12, 21, 9)),
  ]);
  return store;
}

Widget _app(MemoryStore store, GlobalKey<NavigatorState> key) => MaterialApp(
      navigatorKey: key,
      home: PuzzleGate(
        store: store,
        navigatorKey: key,
        schedulerFor: (_) => FakeScheduler(),
        generator: PuzzleGenerator(Random(5)),
        child: const Scaffold(body: Text('home')),
      ),
    );

void main() {
  testWidgets('a wrong answer keeps the reminder open', (tester) async {
    final store = await _store(1);
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(store, key));
    pendingAlarm.value = const PendingAlarm(7, 'done');
    await tester.pumpAndSettle();
    expect(find.text('Solve it'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '99999');
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(find.text('Not quite. Here is a new one.'), findsOneWidget);
    expect((await ReminderRepository(store).load()).single.done, isFalse);
  });

  testWidgets('the right answer finishes the reminder and closes the puzzle', (tester) async {
    final store = await _store(1);
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(store, key));
    pendingAlarm.value = const PendingAlarm(7, 'done');
    await tester.pumpAndSettle();
    final answer = PuzzleGenerator(Random(5)).next({PuzzleKind.math}, 1).answer;
    await tester.enterText(find.byType(TextField), answer);
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(find.text('Solve it'), findsNothing);
    expect((await ReminderRepository(store).load()).single.done, isTrue);
  });

  testWidgets('with the puzzle off the action applies at once', (tester) async {
    final store = await _store(0);
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(store, key));
    pendingAlarm.value = const PendingAlarm(7, 'done');
    await tester.pumpAndSettle();
    expect(find.text('Solve it'), findsNothing);
    expect((await ReminderRepository(store).load()).single.done, isTrue);
  });
}
