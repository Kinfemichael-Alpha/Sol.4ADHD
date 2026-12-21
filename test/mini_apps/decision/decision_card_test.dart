import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/decision/data/decision.dart';
import 'package:solnest/mini_apps/decision/logic/decision_rules.dart';
import 'package:solnest/mini_apps/decision/ui/widgets/decision_card.dart';

void main() {
  testWidgets('card shows the timer, usual and pick callbacks', (tester) async {
    String? picked;
    String? usual;
    const decision = Decision(
      id: 'x',
      question: 'Snack?',
      options: ['Apple', 'Yogurt'],
      usual: 'Apple',
    );

    await tester.pumpWidget(MaterialApp(
      home: DecisionCard(
        decision: decision,
        seconds: 42,
        note: pickedLine('Apple'),
        onPick: (value) => picked = value,
        onUsual: (value) => usual = value,
      ),
    ));

    expect(find.text('42 s to pick'), findsOneWidget);
    expect(find.text('Usual: Apple'), findsOneWidget);
    expect(find.text('Picked: Apple. Good enough.'), findsOneWidget);

    await tester.tap(find.text('Yogurt'));
    expect(picked, 'Yogurt');
    await tester.tap(find.byTooltip('Remove usual'));
    expect(usual, isNull);
  });
}
