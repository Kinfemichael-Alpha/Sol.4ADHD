import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/reminders/logic/leave_by.dart';

void main() {
  final event = DateTime(2026, 12, 20, 18);

  test('start time subtracts prep and travel', () {
    expect(leaveBy(event, prep: 10, travel: 20), DateTime(2026, 12, 20, 17, 30));
  });

  test('zero buffers keep the event time', () {
    expect(leaveBy(event, prep: 0, travel: 0), event);
  });

  test('head-out time ignores prep', () {
    expect(headOutAt(event, travel: 45), DateTime(2026, 12, 20, 17, 15));
  });

  test('buffers can cross midnight', () {
    expect(
      leaveBy(DateTime(2026, 12, 21, 0, 10), prep: 30, travel: 30),
      DateTime(2026, 12, 20, 23, 10),
    );
  });
}
