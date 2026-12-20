import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/home_card/current_step.dart';
import 'package:solnest/mini_apps/first_step/data/first_step_repository.dart';

void main() {
  test('no step when First Step is not started', () {
    expect(currentStep(const FirstStepSnapshot(steps: ['Open the file'])), isNull);
  });

  test('shows the step at the current index', () {
    const snapshot = FirstStepSnapshot(
      steps: ['Open the file', 'Write one line'],
      index: 1,
      started: true,
    );
    expect(currentStep(snapshot), 'Write one line');
  });

  test('no step once every step is done', () {
    const snapshot = FirstStepSnapshot(
      steps: ['Open the file'],
      index: 1,
      started: true,
    );
    expect(currentStep(snapshot), isNull);
  });

  test('blank steps and bad indexes give nothing', () {
    expect(
      currentStep(const FirstStepSnapshot(steps: ['  '], started: true)),
      isNull,
    );
    expect(
      currentStep(const FirstStepSnapshot(steps: ['a'], index: -1, started: true)),
      isNull,
    );
  });

  test('current task shows only while a step is in progress', () {
    const running = FirstStepSnapshot(
      task: ' Tax form ',
      steps: ['Find the form'],
      started: true,
    );
    expect(currentTask(running), 'Tax form');
    const done = FirstStepSnapshot(
      task: 'Tax form',
      steps: ['Find the form'],
      index: 1,
      started: true,
    );
    expect(currentTask(done), isNull);
  });
}
