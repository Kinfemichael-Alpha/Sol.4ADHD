import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/transition/transition_card.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/core/transition/transition_repository.dart';
import 'package:solnest/core/transition/transition_state.dart';
import 'package:solnest/mini_apps/first_step/data/first_step_repository.dart';

void main() {
  testWidgets('timer bridge shows the next tiny step and dismisses', (tester) async {
    final store = MemoryStore();
    final now = DateTime(2026, 12, 20, 10);
    await TransitionRepository(store).saveNext(
      TransitionState(title: 'Timer', step: '', at: now),
    );
    await FirstStepRepository(store).save(const FirstStepSnapshot(
      task: 'Taxes',
      steps: ['Open folder'],
      index: 0,
      started: true,
    ));

    await tester.pumpWidget(MaterialApp(home: TransitionCard(store: store)));
    await tester.pumpAndSettle();

    expect(find.text('Timer done. Next tiny step: Open folder'), findsOneWidget);
    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Timer done'), findsNothing);
  });

  testWidgets('re-entry bridge names the paused task', (tester) async {
    final store = MemoryStore();
    await TransitionRepository(store).saveReentry(
      TransitionState(
        title: 'Taxes',
        step: 'Open folder',
        at: DateTime(2026, 12, 20, 10),
      ),
    );

    await tester.pumpWidget(MaterialApp(home: TransitionCard(store: store)));
    await tester.pumpAndSettle();

    expect(
      find.text('You were doing Taxes. Next tiny step is Open folder.'),
      findsOneWidget,
    );
  });
}
