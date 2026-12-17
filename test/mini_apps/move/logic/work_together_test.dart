import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/logic/work_together_plan.dart';
import 'package:solnest/mini_apps/move/logic/work_together_session.dart';

List<String> labels(int minutes) =>
    workCheckpoints(minutes).map((c) => '${c.minute}:${c.label}').toList();

void main() {
  test('25 minute plan has a checkpoint every 5 minutes', () {
    expect(labels(25), [
      '5:Still on it?',
      '10:Still on it?',
      '15:Halfway',
      '20:Almost there',
      '25:Done',
    ]);
  });

  test('45 minute plan has a checkpoint every 5 minutes', () {
    expect(labels(45), [
      '5:Still on it?',
      '10:Still on it?',
      '15:Still on it?',
      '20:Still on it?',
      '25:Halfway',
      '30:Still on it?',
      '35:Still on it?',
      '40:Almost there',
      '45:Done',
    ]);
  });

  test('too short a length has no checkpoints', () {
    expect(workCheckpoints(4), isEmpty);
    expect(workCheckpoints(0), isEmpty);
  });

  test('session follows the clock and reaches checkpoints', () {
    var now = DateTime(2026, 12, 17, 9);
    final session = WorkTogetherSession(clock: () => now);
    session.start(minutes: 25, task: '  Essay  ');
    final first = session.checkpoints.first;

    expect(session.task, 'Essay');
    expect(session.isReached(first), isFalse);
    now = now.add(const Duration(minutes: 5));
    expect(session.isReached(first), isTrue);
    expect(session.clockText, '20:00');
    expect(session.finished, isFalse);

    now = now.add(const Duration(minutes: 30));
    expect(session.elapsedSeconds, 25 * 60);
    expect(session.clockText, '0:00');
    expect(session.finished, isTrue);
  });

  test('only 25 or 45 minutes can start and stop resets', () {
    final session = WorkTogetherSession(clock: DateTime.now);
    session.start(minutes: 30);
    expect(session.running, isFalse);
    session.start(minutes: 45, task: 'Read');
    expect(session.running, isTrue);
    session.stop();
    expect(session.running, isFalse);
    expect(session.task, '');
  });
}
