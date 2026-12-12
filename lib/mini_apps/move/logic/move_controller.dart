import 'package:flutter/foundation.dart';

import '../data/move_repository.dart';
import 'move_counter.dart';
import 'move_session.dart';

class MoveController extends ChangeNotifier {
  MoveController(
    this._repository, {
    DateTime Function()? clock,
  }) : counter = MoveCounter(clock: clock);

  final MoveRepository _repository;
  final MoveCounter counter;
  MoveSession session = const MoveSession();
  List<int> history = const [];

  Future<void> load() async {
    history = await _repository.load();
    notifyListeners();
  }

  void selectExercise(MoveExercise exercise) {
    final unit = exercise == MoveExercise.plank
        ? MoveGoalUnit.minutes
        : MoveGoalUnit.count;
    session = session.copyWith(exercise: exercise, unit: unit);
    counter.goal = 10;
    counter.unit = unit;
    counter.reset();
    notifyListeners();
  }

  void setGoal(int value) {
    if (value < 1) return;
    session = session.copyWith(goal: value);
    counter.goal = value;
    counter.reset();
    notifyListeners();
  }

  void start() {
    if (session.status == MoveSessionStatus.finished) return;
    session = session.copyWith(status: MoveSessionStatus.running);
    counter.start();
    notifyListeners();
  }

  void pause() {
    counter.pause();
    notifyListeners();
  }

  void tick() {
    counter.tick();
    notifyListeners();
  }

  void increment() {
    counter.increment();
    notifyListeners();
  }

  void undo() {
    counter.undo();
    notifyListeners();
  }

  Future<void> finish() async {
    if (session.status == MoveSessionStatus.finished) return;
    counter.running = false;
    session = session.copyWith(status: MoveSessionStatus.finished);
    final count = session.unit == MoveGoalUnit.minutes
        ? (counter.elapsedSeconds / 60).ceil()
        : counter.count;
    await _repository.save(count);
    history = await _repository.load();
    notifyListeners();
  }

  void reset() {
    session = session.copyWith(status: MoveSessionStatus.idle);
    counter.reset();
    notifyListeners();
  }
}
