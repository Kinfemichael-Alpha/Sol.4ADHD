import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/launch_pads/data/pad_repository.dart';
import 'package:solnest/mini_apps/launch_pads/logic/launch_controller.dart';
import 'package:solnest/mini_apps/launch_pads/logic/pad_summary.dart';
import 'package:solnest/mini_apps/launch_pads/ui/screens/launch_pads_screen.dart';

void main() {
  var now = DateTime(2026, 12, 21, 8);

  LaunchController make(MemoryStore store) =>
      LaunchController(PadRepository(store), clock: () => now);

  test('summary lines are calm', () {
    expect(padSummary(0, 0), 'Add the first thing');
    expect(padSummary(2, 5), '2 of 5 ready');
    expect(padSummary(5, 5), 'All set. Go.');
  });

  test('ticks are saved today and gone tomorrow', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.load();
    await c.toggle('leave', 'Keys');
    expect(c.doneCount('leave'), 1);

    final same = make(store);
    await same.load();
    expect(same.isTicked('leave', 'Keys'), isTrue);

    now = DateTime(2026, 12, 22, 8);
    final next = make(store);
    await next.load();
    expect(next.isTicked('leave', 'Keys'), isFalse);
    now = DateTime(2026, 12, 21, 8);
  });

  test('items can be added and removed, and persist', () async {
    final store = MemoryStore();
    final c = make(store);
    await c.load();
    await c.addItem('bed', 'Brush teeth');
    await c.addItem('bed', 'Brush teeth');
    await c.addItem('bed', '   ');
    await c.removeItem('bed', 'Alarm set');
    final again = make(store);
    await again.load();
    expect(again.itemsOf('bed'), ['Phone on charge', 'Clothes ready', 'Water by the bed', 'Brush teeth']);
  });

  testWidgets('screen shows pads and ticking updates progress', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: LaunchPadsScreen(store: MemoryStore(), clock: () => now),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Leaving home'), findsOneWidget);
    await tester.tap(find.text('Leaving home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keys'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 5 ready'), findsOneWidget);
  });
}
