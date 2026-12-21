import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/transition/transition_rules.dart';
import 'package:solnest/core/transition/transition_state.dart';

void main() {
  test('wrap-up notices only fire at 5 and 2 minutes', () {
    expect(wrapUpNotice(300), 'Wrap up in 5 minutes.');
    expect(wrapUpNotice(120), 'Wrap up in 2 minutes.');
    expect(wrapUpNotice(299), isNull);
    expect(wrapUpNotice(60), isNull);
  });

  test('next action is one line and never guilt-trips', () {
    expect(nextActionLine('  Open the form  '), 'Timer done. Next tiny step: Open the form');
    expect(nextActionLine(null), 'Timer done. Pick one tiny step next.');
    expect(nextActionLine(''), isNot(contains('missed')));
  });

  test('re-entry names what was happening and one next step', () {
    expect(
      reentryLine('Taxes', 'Open folder'),
      'You were doing Taxes. Next tiny step is Open folder.',
    );
    expect(reentryLine('Taxes', ''), contains('Pick up where you like'));
  });

  test('empty or corrupt transition state is ignored', () {
    expect(TransitionState.decode(''), isNull);
    expect(TransitionState.decode('not json'), isNull);
    final state = TransitionState(title: 'Taxes', step: 'Open', at: DateTime(2026));
    expect(TransitionState.decode(state.encode())?.title, 'Taxes');
  });
}
