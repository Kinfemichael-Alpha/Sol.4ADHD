import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/rhythm/data/observation.dart';
import 'package:solnest/mini_apps/rhythm/logic/rhythm_stats.dart';

Observation obs(String task, int minutes, int hour, int snoozes) => Observation(
      id: '$task-$minutes',
      task: task,
      minutes: minutes,
      hour: hour,
      snoozes: snoozes,
      at: DateTime(2026, 12, 20, hour),
    );

void main() {
  test('median is used for duration, hour and snoozes', () {
    expect(medianOf([30, 10, 20]), 20);
    expect(medianOf([30, 10]), 30);
    expect(medianOf(const []), 0);
    expect(averageOf([0, 2, 1]), 1.0);
  });

  test('stats group by task and explain the suggestion', () {
    final stats = buildStats([
      obs('Pay bills', 10, 9, 0),
      obs('pay bills', 20, 10, 2),
      obs('PAY BILLS', 30, 11, 1),
      obs('Call Sam', 8, 14, 0),
    ]);
    final bills = stats.firstWhere((s) => s.task == 'PAY BILLS');
    expect(bills.samples, 3);
    expect(bills.medianMinutes, 20);
    expect(bills.bestHour, 10);
    expect(bills.averageSnoozes, 1.0);
    expect(bills.bufferMinutes, 5);
    expect(bills.suggestedMinutes, 25);
    expect(bills.suggestionLine, 'Try 10:05 · allow 25 min');
    expect(bills.explanation, contains('usually takes 20 min'));
    expect(bills.handoffText, contains('Pay bills'));
  });

  test('minimum buffer is two minutes', () {
    final stats = buildStats([obs('Short', 8, 14, 3)]).single;
    expect(stats.bufferMinutes, 2);
    expect(stats.suggestedMinutes, 10);
    expect(clockOf(stats.suggestedAtMinutes), '14:20');
  });

  test('suggested time wraps past midnight', () {
    final stats = buildStats([obs('Early', 60, 0, 0)]).single;
    expect(stats.suggestedAtMinutes, -45);
    expect(clockOf(stats.suggestedAtMinutes), '23:15');
    expect(clockOf(-10), '23:50');
  });
}
