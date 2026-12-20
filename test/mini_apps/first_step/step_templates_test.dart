import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/first_step/data/first_step_repository.dart';
import 'package:solnest/mini_apps/first_step/logic/first_step_controller.dart';
import 'package:solnest/mini_apps/first_step/logic/step_templates.dart';

void main() {
  test('keywords pick a matching tiny starter', () {
    expect(suggestStepsFor('Clean the kitchen').first, contains('Pick up one thing'));
    expect(suggestStepsFor('Reply to Sam').first, 'Open the app or the draft');
    expect(suggestStepsFor('go for a RUN').last, 'Move for just 2 minutes');
  });

  test('unknown tasks still get two gentle steps', () {
    final steps = suggestStepsFor('Something odd');
    expect(steps.length, 2);
    expect(steps.last, contains('2-minute'));
  });

  test('controller adds suggestions only to an empty list', () async {
    final c = FirstStepController(FirstStepRepository(MemoryStore()));
    await c.setTask('Pay the bill');
    await c.suggestSteps();
    expect(c.steps.length, 2);
    await c.suggestSteps();
    expect(c.steps.length, 2);
  });
}
