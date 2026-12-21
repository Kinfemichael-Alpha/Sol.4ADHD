import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/daily_review/daily_review_screen.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/first_step/data/first_step_repository.dart';
import 'package:solnest/mini_apps/wins/data/win.dart';
import 'package:solnest/mini_apps/wins/data/win_repository.dart';

void main() {
  testWidgets('daily review shows today wins and one next step', (tester) async {
    final store = MemoryStore();
    final now = DateTime(2026, 12, 20, 15);
    await WinRepository(store).save([
      Win(id: 1, text: 'Sent the form', day: now),
      Win(id: 2, text: 'Old win', day: DateTime(2026, 12, 1)),
    ]);
    await FirstStepRepository(store).save(const FirstStepSnapshot(
      task: 'Taxes',
      steps: ['Open the folder'],
      index: 0,
      started: true,
    ));

    await tester.pumpWidget(MaterialApp(home: DailyReviewScreen(store: store, clock: () => now)));
    await tester.pumpAndSettle();

    expect(find.text('1 thing got done today.'), findsOneWidget);
    expect(find.text('· Sent the form'), findsOneWidget);
    expect(find.text('Old win'), findsNothing);
    expect(find.text('Open the folder'), findsOneWidget);
  });
}
