import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/mini_app/app_scope.dart';
import 'package:solnest/core/mini_app/handoff_inbox.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/decision/ui/screens/decision_screen.dart';

void main() {
  testWidgets('pick shows good-enough line and can become a first step',
      (tester) async {
    final inbox = HandoffInbox();
    String? opened;
    await tester.pumpWidget(MaterialApp(
      home: AppScope(
        store: MemoryStore(),
        inbox: inbox,
        openMiniApp: (_, id) => opened = id,
        child: const DecisionScreen(),
      ),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rice bowl'));
    await tester.pumpAndSettle();
    expect(find.text('Picked: Rice bowl. Good enough.'), findsOneWidget);

    await tester.ensureVisible(find.text('Use as first step'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use as first step'));
    expect(inbox.take('first_step')?.payload, 'Rice bowl');
    expect(opened, 'first_step');
  });

  testWidgets('after 60 seconds the saved usual is chosen for you',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: AppScope(
        store: MemoryStore(),
        inbox: HandoffInbox(),
        openMiniApp: (_, __) {},
        child: const DecisionScreen(),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 60));

    expect(find.text('Time is up. Good enough: Sandwich.'), findsOneWidget);
  });
}
