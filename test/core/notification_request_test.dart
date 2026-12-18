import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/notifications/notification_request.dart';
import 'package:solnest/mini_apps/reminders/logic/escalation_plan.dart';

NotificationRequest request({bool ongoing = false}) => NotificationRequest(
      id: 1,
      title: 't',
      body: 'b',
      at: DateTime(2026, 12, 18),
      channelId: 'c',
      channelName: 'n',
      ongoing: ongoing,
    );

void main() {
  test('requests are not ongoing unless asked', () {
    expect(request().ongoing, isFalse);
    expect(request(ongoing: true).ongoing, isTrue);
  });

  test('the escalation has three levels, so level 2 is the last', () {
    expect(nudgeGaps.length - 1, 2);
  });
}
