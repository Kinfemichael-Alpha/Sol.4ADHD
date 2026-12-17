import '../data/move_bests.dart';
import '../data/move_repository.dart';
import 'move_session.dart';

/// Saves a finished session and keeps the user's personal bests.
class MoveResultRecorder {
  MoveResultRecorder(this._repository);

  final MoveRepository _repository;
  MoveBests bests = MoveBests.empty;

  Future<void> load() async => bests = await _repository.loadBests();

  /// Best for [exercise]: repetitions, or seconds for the plank.
  int bestOf(MoveExercise exercise) => bests.of(exercise.handoffPayload);

  Future<void> record(MoveExercise exercise, int count, int seconds) async {
    await _repository.save(count);
    final value = exercise == MoveExercise.plank ? seconds : count;
    final next = bests.withResult(exercise.handoffPayload, value);
    if (identical(next, bests)) return;
    bests = next;
    await _repository.saveBests(next);
  }
}
