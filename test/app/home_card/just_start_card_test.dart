import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/app/home_card/just_start_card.dart';

void main() {
  testWidgets('card opens the 2-minute Just start screen', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: JustStartCard())),
    );
    expect(find.text('Hard to begin?'), findsOneWidget);
    await tester.tap(find.text('Just start'));
    await tester.pumpAndSettle();
    expect(find.text('What would you like to start?'), findsOneWidget);
  });
}
