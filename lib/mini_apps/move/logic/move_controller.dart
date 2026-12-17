import 'package:flutter/foundation.dart';

import '../data/move_repository.dart';
import 'move_result_recorder.dart';
import 'move_counter.dart';
import 'move_plank_timer.dart';
import 'move_session.dart';

class MoveController extends ChangeNotifier {
  MoveController(this._repository, {DateTime Function()? clock, VoidCallback? onGoalReached})
      : counter = MoveCounter(clock: clock) {
    plankTimer = MovePlankTimer(_repository, counter, onGoalReached: onGoalReached);
  }

  final MoveRepository _repository;
  final MoveCounter counter;
  late final MovePlankTimer plankTimer;
  MoveSession session = const MoveSession();
  List<int> history = const [];
  bool backgroundCutoffReached = false;
  late final results = MoveResultRecorder(_repository);
  Future<void> load() async {
    history = await _repository.load();
    await results.load();
    if (await plankTimer.restore()) {
      session = session.copyWith(
        exercise: MoveExercise.plank,
        unit: MoveGoalUnit.minutes,
        goal: counter.goal,
        status: MoveSessionStatus.running,
      );
      backgroundCutoffReached = plankTimer.endedAfterBackgroundLimit;
      if (backgroundCutoffReached) await finish();
    }
    notifyListeners();
  }

  Future<void> selectExercise(MoveExercise exercise) async {
    await plankTimer.reset();
    final unit = exercise == MoveExercise.plank
        ? MoveGoalUnit.minutes
        : MoveGoalUnit.count;
    session = session.copyWith(exercise: exercise, unit: unit);
    counter.goal = 10;
    counter.unit = unit;
    counter.reset();
    notifyListeners();
  }
  Future<void> setGoal(int value) async {
    if (value < 1) return;
    await plankTimer.reset();
    session = session.copyWith(goal: value);
    counter.goal = value;
    counter.reset();
    notifyListeners();
  }

  Future<void> start() async {
    if (session.status == MoveSessionStatus.finished) return;
    session = session.copyWith(status: MoveSessionStatus.running);
    if (session.exercise == MoveExercise.plank) {
      await plankTimer.start();
    } else {
      counter.start();
    }
    notifyListeners();
  }
  Future<void> pause() async {
    if (session.exercise == MoveExercise.plank) {
      await plankTimer.pause();
    } else {
      counter.pause();
    }
    notifyListeners();
  }
  Future<void> onBackground() => plankTimer.background();
  Future<void> onResume() async {
    if (await plankTimer.resume()) {
      backgroundCutoffReached = true;
      await finish();
    }
    notifyListeners();
  }
  void tick() {
    if (session.exercise == MoveExercise.plank) {
      plankTimer.tick();
    } else {
      counter.tick();
    }
    notifyListeners();
  }
  void increment() => _update(counter.increment);
  void undo() => _update(counter.undo);

  Future<void> finish() async {
    if (session.status == MoveSessionStatus.finished) return;
    counter.running = false;
    session = session.copyWith(status: MoveSessionStatus.finished);
    await plankTimer.clear();
    final count = session.unit == MoveGoalUnit.minutes
        ? (counter.elapsedSeconds / 60).ceil()
        : counter.count;
    await results.record(session.exercise, count, counter.elapsedSeconds);
    history = await _repository.load();
    notifyListeners();
  }

  Future<void> reset() async {
    session = session.copyWith(status: MoveSessionStatus.idle);
    counter.reset();
    backgroundCutoffReached = false;
    await plankTimer.reset();
    notifyListeners();
  }

  void _update(void Function() action) {
    action();
    notifyListeners();
  }
}
