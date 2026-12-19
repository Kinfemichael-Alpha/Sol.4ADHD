import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/visual_timer/logic/timer_controller.dart';

void main() {
  test('counts down only while running', () {
    final timer = TimerController(minutes: 5);
    timer.tick();
    expect(timer.remaining, 300);
    timer.toggle();
    timer.tick();
    expect(timer.remaining, 299);
    expect(timer.clock, '4:59');
  });

  test('stops at zero', () {
    final timer = TimerController(minutes: 5)..toggle();
    for (var i = 0; i < 400; i++) {
      timer.tick();
    }
    expect(timer.finished, isTrue);
    expect(timer.running, isFalse);
  });

  test('select and reset', () {
    final timer = TimerController()..select(15);
    expect(timer.remaining, 900);
    timer.toggle();
    timer.tick();
    timer.reset();
    expect(timer.remaining, 900);
    expect(timer.running, isFalse);
  });

  test('fires the finish callback once at zero', () {
    var cues = 0;
    final timer = TimerController(minutes: 1, onFinished: () => cues++);
    timer.toggle();
    for (var i = 0; i < 60; i++) {
      timer.tick();
    }
    expect(cues, 1);
    timer.tick();
    expect(cues, 1);
  });

  test('does not fire when restored already finished', () {
    var cues = 0;
    final timer = TimerController(minutes: 0, onFinished: () => cues++);
    timer.tick();
    expect(cues, 0);
    expect(timer.finished, isTrue);
  });
}
