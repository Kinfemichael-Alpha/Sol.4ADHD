import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/mini_app/app_scope.dart';
import 'package:solnest/core/mini_app/handoff_inbox.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/core/widgets/park_thought_button.dart';

Widget _host({ParkThought? park}) => MaterialApp(
      home: AppScope(
        store: MemoryStore(),
        inbox: HandoffInbox(),
        openMiniApp: (_, __) {},
        parkThought: park,
        child: const Scaffold(body: ParkThoughtButton()),
      ),
    );

void main() {
  testWidgets('hidden without a place to park thoughts', (tester) async {
    await tester.pumpWidget(_host());
    expect(find.text('Park a thought'), findsNothing);
  });

  testWidgets('parks the typed thought and confirms', (tester) async {
    final parked = <String>[];
    await tester.pumpWidget(_host(park: (t) async {
      parked.add(t);
      return true;
    }));
    await tester.tap(find.text('Park a thought'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.text('Park it'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(parked, ['Buy milk']);
    expect(find.text('Parked. Back to what you were doing.'), findsOneWidget);
  });

  testWidgets('empty text is not parked', (tester) async {
    final parked = <String>[];
    await tester.pumpWidget(_host(park: (t) async {
      parked.add(t);
      return true;
    }));
    await tester.tap(find.text('Park a thought'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Park it'));
    await tester.pumpAndSettle();
    expect(parked, isEmpty);
  });
}
