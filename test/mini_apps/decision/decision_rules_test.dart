import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/decision/data/decision.dart';
import 'package:solnest/mini_apps/decision/logic/decision_rules.dart';

Decision card({String? usual, List<String>? options}) => Decision(
      id: 'x',
      question: 'Q?',
      options: options ?? const ['A', 'B', 'C'],
      usual: usual,
    );

void main() {
  test('choice is time-boxed to 60 seconds', () {
    expect(pickSeconds, 60);
    expect(secondsLine(60), '60 s to pick');
    expect(secondsLine(0), contains('Good enough'));
    expect(secondsLine(0), isNot(contains('missed')));
  });

  test('saved usual wins only while it is still an option', () {
    expect(chooseFor(card(usual: 'B')), 'B');
    expect(chooseFor(card(usual: 'Z')), 'A');
    expect(chooseFor(card(usual: null)), 'A');
  });

  test('copy is neutral and says what was chosen', () {
    expect(pickedLine('A'), 'Picked: A. Good enough.');
    expect(timedOutLine('A'), 'Time is up. Good enough: A.');
    expect(usualLine(card(usual: null)), 'No usual saved yet.');
    expect(usualLine(card(usual: 'A')), 'Usual: A');
  });
}
