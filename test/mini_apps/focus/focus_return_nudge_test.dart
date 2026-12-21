import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/focus/logic/focus_return_nudge.dart';

void main() {
  test('return nudge is one local request after a two-minute break', () {
    final now = DateTime(2026, 12, 20, 9, 30);
    final request = focusReturnRequest(now);
    expect(request.id, focusReturnNudgeId);
    expect(request.title, 'Return to focus');
    expect(request.body, contains('One small step back'));
    expect(request.at, now.add(const Duration(minutes: 2)));
    expect(request.channelId, 'focus_return');
    expect(request.important, isFalse);
    expect(request.ongoing, isFalse);
  });
}
