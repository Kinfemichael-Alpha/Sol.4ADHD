import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'flow_harness.dart';

void main() {
  testWidgets('a win and a habit show up in Weekly review', (tester) async {
    final app = await pumpFlowApp(tester);
    await skipWelcome(tester);
    await app.controller.install('wins');
    await app.controller.install('habits');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Wins'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Finished a hard email');
    await tester.tap(find.text('Add win'));
    await tester.pumpAndSettle();
    expect(find.text('Finished a hard email'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Habits'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New habit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Walk');
    await tester.tap(find.text('Add habit'));
    await tester.pumpAndSettle();
    expect(find.text('Walk'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Weekly review'));
    await tester.pumpAndSettle();
    expect(find.text('Weekly review'), findsOneWidget);
    expect(find.text('1 wins noted'), findsOneWidget);
    expect(find.text('1 habit check-ins'), findsOneWidget);
  });
}
