import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'flow_harness.dart';

void main() {
  testWidgets('install Brain Dump, save a note, then delete it',
      (tester) async {
    await pumpFlowApp(tester);
    await skipWelcome(tester);
    await addFromLibrary(tester, 'Brain Dump');

    expect(find.text('Brain Dump'), findsOneWidget);
    await tester.tap(find.text('Brain Dump'));
    await tester.pumpAndSettle();

    const note = 'Call the dentist tomorrow';
    await tester.enterText(find.byType(TextField), note);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text(note), findsOneWidget);

    await tester.tap(find.byTooltip('Delete thought'));
    await tester.pumpAndSettle();
    expect(find.text(note), findsNothing);
  });
}
