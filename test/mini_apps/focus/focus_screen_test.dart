import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/ambient/ambient_sound.dart';
import 'package:solnest/core/mini_app/app_scope.dart';
import 'package:solnest/core/mini_app/handoff_inbox.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/focus/ui/screens/focus_screen.dart';

class FakeAmbient implements AmbientSound {
  int starts = 0;
  int stops = 0;

  @override
  Future<bool> start() async {
    starts++;
    return true;
  }

  @override
  Future<void> stop() async {
    stops++;
  }
}

void main() {
  testWidgets('focus screen keeps sound and parking lot on-device', (tester) async {
    final store = MemoryStore();
    final ambient = FakeAmbient();
    await tester.pumpWidget(MaterialApp(
      home: AppScope(
        store: store,
        inbox: HandoffInbox(),
        openMiniApp: (_, __) {},
        child: FocusScreen(
          sound: ambient,
          clock: () => DateTime(2026, 12, 20, 9),
          scheduleReturn: (_) async {},
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('15:00'), findsOneWidget);
    await tester.tap(find.text('5 min'));
    await tester.pump();
    expect(find.text('05:00'), findsOneWidget);

    await tester.tap(find.text('Ambient sound'));
    await tester.pumpAndSettle();
    expect(ambient.starts, 1);
    await tester.tap(find.text('Ambient sound'));
    await tester.pumpAndSettle();
    expect(ambient.stops, greaterThanOrEqualTo(1));

    await tester.enterText(find.byType(TextField).last(), 'Call later');
    await tester.tap(find.text('Park'));
    await tester.pumpAndSettle();
    expect(find.text('Parked in Brain Dump.'), findsOneWidget);
    final thoughts = await store.readList('brain_dump.thoughts');
    expect(thoughts.single, 'Call later');
  });
}
