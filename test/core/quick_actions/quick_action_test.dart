import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/quick_actions/quick_action.dart';

void main() {
  test('widget buttons map to one-tap destinations', () {
    expect(quickActionTarget('capture'), 'brain_dump');
    expect(quickActionTarget('start'), 'first_step');
    expect(quickActionTarget('done'), 'reminders');
  });

  test('unknown or missing actions are ignored', () {
    expect(quickActionTarget(null), isNull);
    expect(quickActionTarget(''), isNull);
    expect(quickActionTarget('delete_everything'), isNull);
    expect(quickActionIds.length, 3);
  });
}
