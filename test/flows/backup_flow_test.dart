import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';

import 'flow_harness.dart';

void main() {
  testWidgets('export from Settings then import into an empty store',
      (tester) async {
    final app = await pumpFlowApp(tester);
    await skipWelcome(tester);
    await app.controller.install('wins');
    await app.controller.install('habits');
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Backup'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create backup'));
    await tester.pumpAndSettle();

    final backup = tester.widget<SelectableText>(find.byType(SelectableText)).data!;
    expect(backup, isNotEmpty);
    final expected = app.controller.installed.map((a) => a.id).toList();

    await tester.pumpWidget(const SizedBox());
    final fresh = await pumpFlowApp(tester, store: MemoryStore());
    await skipWelcome(tester);
    await fresh.controller.install('brain_dump');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Backup'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), backup);
    await tester.tap(find.text('Restore backup'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Restored'), findsOneWidget);

    await fresh.controller.load();
    expect(fresh.controller.installed.map((a) => a.id).toList(), expected);
  });
}
