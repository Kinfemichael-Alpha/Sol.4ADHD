import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/focus/logic/focus_timer_controller.dart';

void main() {
  test('counts down, pauses and restores', () {
    final c = FocusTimerController(minutes: 1);
    expect(c.clock, '01:00');
    expect(c.fraction, 1.0);
    c.start();
    c.tick();
    expect(c.clock, '00:59');
    expect(c.fraction, lessThan(1.0));
    c.pause();
    c.tick();
    expect(c.clock, '00:59');
    c.reset();
    expect(c.clock, '01:00');
    c.dispose();
  });

  test('fires once at zero and cannot be restarted', () {
    var done = 0;
    final c = FocusTimerController(minutes: 1, onFinished: () => done++);
    c.start();
    for (var i = 0; i < 60; i++) {
      c.tick();
    }
    expect(done, 1);
    expect(c.finished, isTrue);
    expect(c.running, isFalse);
    c.start();
    c.tick();
    expect(done, 1);
    c.dispose();
  });

  test('select rescales the whole block', () {
    final c = FocusTimerController(minutes: 15);
    c.select(5);
    expect(c.minutes, 5);
    expect(c.clock, '05:00');
    expect(c.fraction, 1.0);
    c.dispose();
  });
}
