import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_repository.dart';
import 'package:solnest/mini_apps/move/logic/move_controller.dart';
import 'package:solnest/mini_apps/move/logic/move_session.dart';

void main() {
  test('resume computes elapsed time after a 30-second background gap', () async {
    var now = DateTime(2026, 12, 15, 10);
    final controller = MoveController(
      MoveRepository(MemoryStore(), clock: () => now),
      clock: () => now,
    );
    await controller.load();
    await controller.selectExercise(MoveExercise.plank);
    await controller.start();
    await controller.onBackground();

    now = now.add(const Duration(seconds: 30));
    await controller.onResume();

    expect(controller.counter.elapsedSeconds, 30);
    expect(controller.counter.running, isTrue);
  });

  test('more than ten minutes away ends at the background checkpoint', () async {
    var now = DateTime(2026, 12, 15, 10);
    final store = MemoryStore();
    final controller = MoveController(
      MoveRepository(store, clock: () => now),
      clock: () => now,
    );
    await controller.load();
    await controller.selectExercise(MoveExercise.plank);
    await controller.start();
    now = now.add(const Duration(seconds: 30));
    await controller.onBackground();

    now = now.add(const Duration(minutes: 10, seconds: 1));
    await controller.onResume();

    expect(controller.session.status, MoveSessionStatus.finished);
    expect(controller.counter.elapsedSeconds, 30);
    expect(controller.backgroundCutoffReached, isTrue);
    expect(controller.history, [1]);
  });

  test('plank start time and elapsed duration survive controller reload', () async {
    var now = DateTime(2026, 12, 15, 10);
    final store = MemoryStore();
    final first = MoveController(
      MoveRepository(store, clock: () => now),
      clock: () => now,
    );
    await first.load();
    await first.selectExercise(MoveExercise.plank);
    await first.start();

    now = now.add(const Duration(seconds: 30));
    final restored = MoveController(
      MoveRepository(store, clock: () => now),
      clock: () => now,
    );
    await restored.load();

    expect(restored.session.exercise, MoveExercise.plank);
    expect(restored.counter.elapsedSeconds, 30);
    expect(restored.counter.running, isTrue);
  });
}
