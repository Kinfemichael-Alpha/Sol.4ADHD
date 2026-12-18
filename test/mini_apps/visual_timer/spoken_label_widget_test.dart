import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/mini_apps/visual_timer/ui/screens/visual_timer_screen.dart';

void main() {
  testWidgets('shows the spoken time under the numbers', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: VisualTimerScreen()));
    expect(find.text('about 5 minutes left'), findsOneWidget);

    await tester.tap(find.text('15 min'));
    await tester.pump();
    expect(find.text('about 15 minutes left'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
