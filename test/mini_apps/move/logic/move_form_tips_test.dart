import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/logic/move_form_tips.dart';

void main() {
  test('form tips have four or five short items', () {
    expect(moveFormTips.length, greaterThanOrEqualTo(4));
    expect(moveFormTips.length, lessThanOrEqualTo(5));
    for (final tip in moveFormTips) {
      expect(tip.length, lessThan(120));
    }
  });
}
