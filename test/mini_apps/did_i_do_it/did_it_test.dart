import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/did_i_do_it/data/confirm_repository.dart';
import 'package:solnest/mini_apps/did_i_do_it/logic/confirm_text.dart';
import 'package:solnest/mini_apps/did_i_do_it/logic/did_it_controller.dart';
import 'package:solnest/mini_apps/did_i_do_it/ui/screens/did_i_do_it_screen.dart';

void main() {
  final now = DateTime(2026, 12, 20, 21, 5);

  test('status text is calm and exact', () {
    expect(confirmText(null, now), 'Not confirmed yet');
    expect(confirmText(DateTime(2026, 12, 20, 8, 42), now), 'Confirmed today at 8:42 AM');
    expect(confirmText(DateTime(2026, 12, 20, 0, 5), now), 'Confirmed today at 12:05 AM');
    expect(confirmText(DateTime(2026, 12, 19, 22, 0), now), 'Confirmed yesterday at 10:00 PM');
    expect(confirmText(DateTime(2026, 12, 10, 22, 0), now), 'Not confirmed today');
  });

  test('confirm is saved and loaded back', () async {
    final store = MemoryStore();
    final c = DidItController(ConfirmRepository(store), clock: () => now);
    await c.confirm('door');
    final again = DidItController(ConfirmRepository(store), clock: () => now);
    await again.load();
    expect(again.lastFor('door'), now);
    expect(again.lastFor('stove'), isNull);
  });

  testWidgets('tapping Done shows the confirmation', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: DidIDoItScreen(store: MemoryStore(), clock: () => now),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Not confirmed yet'), findsNWidgets(4));
    await tester.tap(find.text('Done').first);
    await tester.pumpAndSettle();
    expect(find.text('Confirmed today at 9:05 PM'), findsOneWidget);
  });
}
