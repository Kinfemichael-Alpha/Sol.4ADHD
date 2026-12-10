import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/brain_dump/data/thought_repository.dart';
import 'package:solnest/mini_apps/brain_dump/logic/thoughts_controller.dart';
import 'package:solnest/mini_apps/first_step/data/first_step_repository.dart';
import 'package:solnest/mini_apps/first_step/logic/first_step_controller.dart';

void main() {
  test('brain dump saves newest first and persists', () async {
    final store = MemoryStore();
    final controller = ThoughtsController(ThoughtRepository(store));
    await controller.add('one');
    await controller.add('  two ');
    await controller.add('   ');
    expect(controller.thoughts, ['two', 'one']);
    final reloaded = ThoughtsController(ThoughtRepository(store));
    await reloaded.load();
    expect(reloaded.thoughts, ['two', 'one']);
    await reloaded.removeAt(0);
    expect(reloaded.thoughts, ['one']);
  });

  test('first step walks through phases', () async {
    final controller = FirstStepController(FirstStepRepository(MemoryStore()));
    expect(controller.phase, FirstStepPhase.askTask);
    await controller.setTask('File taxes');
    expect(controller.phase, FirstStepPhase.planSteps);
    await controller.begin();
    expect(controller.phase, FirstStepPhase.planSteps);
    await controller.addStep('Find folder');
    await controller.addStep('Open website');
    await controller.begin();
    expect(controller.phase, FirstStepPhase.doing);
    await controller.shrink('Stand up');
    expect(controller.currentStep, 'Stand up');
    await controller.done();
    await controller.done();
    await controller.done();
    expect(controller.phase, FirstStepPhase.finished);
    await controller.startOver();
    expect(controller.phase, FirstStepPhase.askTask);
  });

  test('first step state survives reload', () async {
    final store = MemoryStore();
    final first = FirstStepController(FirstStepRepository(store));
    await first.setTask('Task');
    await first.addStep('A');
    await first.begin();
    final second = FirstStepController(FirstStepRepository(store));
    await second.load();
    expect(second.phase, FirstStepPhase.doing);
    expect(second.currentStep, 'A');
  });
}
