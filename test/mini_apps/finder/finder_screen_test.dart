import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/mini_app/app_scope.dart';
import 'package:solnest/core/mini_app/handoff_inbox.dart';
import 'package:solnest/core/photo/photo_path_picker.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/finder/ui/screens/finder_screen.dart';

class FakePicker implements PhotoPathPicker {
  @override
  Future<String?> pick() async => null;
}

void main() {
  testWidgets('saves a spot and confirms a did-I-do-it action', (tester) async {
    final store = MemoryStore();
    await tester.pumpWidget(MaterialApp(
      home: AppScope(
        store: store,
        inbox: HandoffInbox(),
        openMiniApp: (_, __) {},
        child: FinderScreen(picker: FakePicker()),
      ),
    ));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Wallet');
    await tester.enterText(find.byType(TextField).at(1), 'on the desk');
    await tester.tap(find.text('Save spot'));
    await tester.pumpAndSettle();
    expect(find.text('Wallet'), findsOneWidget);
    expect(find.textContaining('on the desk'), findsOneWidget);

    await tester.tap(find.text('Door locked'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Confirmed'), findsOneWidget);
  });
}
