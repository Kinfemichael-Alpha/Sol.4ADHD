import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/wins/ui/screens/wins_screen.dart';

void main() {
  // 2026-12-15 is a Tuesday.
  final now = DateTime(2026, 12, 15, 10, 0);

  Future<void> pumpScreen(WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: WinsScreen(store: MemoryStore(), clock: () => now),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('win input has a label', (tester) async {
    await pumpScreen(tester);
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.decoration?.labelText, 'A small win');
  });

  testWidgets('day summary has a semantic label with day and count',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpScreen(tester);

    await tester.enterText(find.byType(TextField), 'First win');
    await tester.tap(find.text('Add win'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Second win');
    await tester.tap(find.text('Add win'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Tuesday, 2 wins'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('delete button has a tooltip', (tester) async {
    await pumpScreen(tester);
    await tester.enterText(find.byType(TextField), 'One win');
    await tester.tap(find.text('Add win'));
    await tester.pumpAndSettle();

    final delete = tester.widget<IconButton>(find.byType(IconButton));
    expect(delete.tooltip, 'Delete');
  });
}
