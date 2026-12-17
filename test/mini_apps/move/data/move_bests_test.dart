import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/move/data/move_bests.dart';
import 'package:solnest/mini_apps/move/data/move_repository.dart';
import 'package:solnest/mini_apps/move/logic/move_result_recorder.dart';
import 'package:solnest/mini_apps/move/logic/move_session.dart';

void main() {
  test('best changes only when beaten', () {
    final first = MoveBests.empty.withResult('push-up', 10);
    expect(first.of('push-up'), 10);
    expect(identical(first.withResult('push-up', 10), first), isTrue);
    expect(identical(first.withResult('push-up', 4), first), isTrue);
    expect(first.withResult('push-up', 12).of('push-up'), 12);
  });

  test('encode and decode round trip, bad data gives empty', () {
    final bests = MoveBests.empty.withResult('squat', 7);
    expect(MoveBests.decode(bests.encode()).of('squat'), 7);
    expect(MoveBests.decode(null).of('squat'), 0);
    expect(MoveBests.decode('not json').of('squat'), 0);
    expect(MoveBests.decode('[1,2]').of('squat'), 0);
    expect(MoveBests.decode('{"squat":"x","plank":-3}').of('plank'), 0);
  });

  test('push-up and plank are stored separately and persist', () async {
    final store = MemoryStore();
    final recorder = MoveResultRecorder(MoveRepository(store));
    await recorder.record(MoveExercise.pushUp, 15, 0);
    await recorder.record(MoveExercise.plank, 2, 95);
    await recorder.record(MoveExercise.pushUp, 9, 0);

    final reloaded = MoveResultRecorder(MoveRepository(store));
    await reloaded.load();
    expect(reloaded.bestOf(MoveExercise.pushUp), 15);
    expect(reloaded.bestOf(MoveExercise.plank), 95);
    expect(reloaded.bestOf(MoveExercise.squat), 0);
  });

  test('old stores without bests load as empty', () async {
    final recorder = MoveResultRecorder(MoveRepository(MemoryStore()));
    await recorder.load();
    expect(recorder.bestOf(MoveExercise.pushUp), 0);
  });
}
