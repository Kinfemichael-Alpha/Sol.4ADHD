import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/features/guide/guide_content.dart';
import 'package:solnest/features/guide/guide_screen.dart';

void main() {
  test('every section has a title and steps', () {
    for (final s in guideSections) {
      expect(s.title, isNotEmpty);
      expect(s.steps, isNotEmpty);
    }
  });

  testWidgets('guide lists sections and opens one', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GuideScreen()));
    expect(find.text('User guide'), findsOneWidget);
    await tester.tap(find.text(guideSections.first.title));
    await tester.pumpAndSettle();
    expect(find.text('1. ${guideSections.first.steps.first}'), findsOneWidget);
  });
}
