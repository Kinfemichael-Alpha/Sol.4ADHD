import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/logic/just_start_timer.dart';

void main() {
  test('two-minute timer counts down and completes', () {
    var now = DateTime(2026, 12, 16, 10);
    final timer = JustStartTimer(clock: () => now)..start(task: 'Read');
    now = now.add(const Duration(seconds: 30));

    expect(timer.remainingSeconds, 90);
    now = now.add(const Duration(seconds: 90));
    timer.refresh();
    expect(timer.phase, JustStartPhase.complete);
  });

  test('keep going adds another full two minutes', () {
    var now = DateTime(2026, 12, 16, 10);
    final timer = JustStartTimer(clock: () => now)..start();
    now = now.add(const Duration(minutes: 2, seconds: 30));
    timer.refresh();
    timer.keepGoing();

    expect(timer.phase, JustStartPhase.running);
    expect(timer.remainingSeconds, 120);
  });

  test('stop works at any time without a failure state', () {
    var now = DateTime(2026, 12, 16, 10);
    final timer = JustStartTimer(clock: () => now)
      ..start()
      ..stop();

    expect(timer.phase, JustStartPhase.stopped);
    expect(timer.remainingSeconds, 0);

    final completed = JustStartTimer(clock: () => now)..start();
    now = now.add(const Duration(minutes: 2));
    completed.refresh();
    completed.stop();
    expect(completed.phase, JustStartPhase.stopped);
  });

  test('elapsed time continues while away and refreshes on return', () {
    var now = DateTime(2026, 12, 16, 10);
    final timer = JustStartTimer(clock: () => now)..start();
    now = now.add(const Duration(seconds: 45));
    timer.refresh();

    expect(timer.remainingSeconds, 75);
    expect(timer.phase, JustStartPhase.running);
  });

  test('task name is optional and limited to 100 characters', () {
    final timer = JustStartTimer(clock: () => DateTime(2026, 12, 16, 10))
      ..start(task: List.filled(120, 'x').join());

    expect(timer.task, hasLength(100));
  });
}
