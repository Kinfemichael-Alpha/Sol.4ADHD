import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/logic/move_counter.dart';
import 'package:solnest/mini_apps/move/logic/move_session.dart';

void main() {
  test('count increments and undo never goes below zero', () {
    final counter = MoveCounter(goal: 10);
    counter.increment();
    counter.increment();
    counter.undo();
    counter.undo();
    counter.undo();
    expect(counter.count, 0);
  });

  test('minute timer uses injected clock', () {
    var now = DateTime(2026, 12, 12, 10, 0);
    final counter = MoveCounter(
      goal: 1,
      unit: MoveGoalUnit.minutes,
      clock: () => now,
    );
    counter.start();
    now = now.add(const Duration(seconds: 30));
    counter.tick();
    expect(counter.elapsedSeconds, 30);
    now = now.add(const Duration(seconds: 30));
    counter.tick();
    expect(counter.finished, isTrue);
  });
}
