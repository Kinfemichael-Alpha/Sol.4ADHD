import '../data/move_repository.dart';
import 'move_counter.dart';
import 'move_session.dart';

class MovePlankTimer {
  MovePlankTimer(this._repository, this._counter, {this.onGoalReached});

  static const backgroundLimit = Duration(minutes: 10);

  final MoveRepository _repository;
  final MoveCounter _counter;
  /// Called once when the timed goal is reached while the app is open.
  final void Function()? onGoalReached;
  DateTime? _startedAt;
  bool endedAfterBackgroundLimit = false;

  bool get running => _startedAt != null && _counter.running;

  Future<bool> restore() async {
    final snapshot = await _repository.loadPlankTimer();
    if (snapshot == null) return false;
    _startedAt = snapshot.startedAt;
    _counter.goal = snapshot.goalMinutes;
    _counter.unit = MoveGoalUnit.minutes;
    final now = _repository.now;
    if (_isPastLimit(snapshot.backgroundedAt, now)) {
      _setElapsed(snapshot.startedAt, snapshot.backgroundedAt!);
      endedAfterBackgroundLimit = true;
      _startedAt = null;
      await _repository.clearPlankTimer();
      return true;
    }
    _setElapsed(snapshot.startedAt, now);
    _counter.running = !_counter.finished;
    await _repository.clearPlankBackgroundedAt();
    return true;
  }

  Future<void> start() async {
    _startedAt ??= _repository.now.subtract(
      Duration(seconds: _counter.elapsedSeconds),
    );
    endedAfterBackgroundLimit = false;
    await _repository.savePlankTimer(_startedAt!, _counter.goal);
    _counter.start();
  }

  void tick() {
    if (!running || _startedAt == null) return;
    _setElapsed(_startedAt!, _repository.now);
    if (_counter.finished) onGoalReached?.call();
  }

  Future<void> pause() async {
    if (_startedAt != null) _setElapsed(_startedAt!, _repository.now);
    _startedAt = null;
    _counter.pause();
    await _repository.clearPlankTimer();
  }

  Future<void> background() async {
    if (!running) return;
    await _repository.savePlankBackgroundedAt(_repository.now);
  }

  Future<bool> resume() async {
    if (_startedAt == null) return false;
    final snapshot = await _repository.loadPlankTimer();
    final checkpoint = snapshot?.backgroundedAt;
    if (checkpoint == null) return false;
    if (_isPastLimit(checkpoint, _repository.now)) {
      _setElapsed(_startedAt!, checkpoint);
      _counter.running = false;
      _startedAt = null;
      endedAfterBackgroundLimit = true;
      await _repository.clearPlankTimer();
      return true;
    }
    _setElapsed(_startedAt!, _repository.now);
    await _repository.clearPlankBackgroundedAt();
    await _repository.savePlankTimer(_startedAt!, _counter.goal);
    return false;
  }

  Future<void> clear() async {
    _startedAt = null;
    await _repository.clearPlankTimer();
  }

  Future<void> reset() async {
    endedAfterBackgroundLimit = false;
    await clear();
  }

  bool _isPastLimit(DateTime? backgroundedAt, DateTime now) =>
      backgroundedAt != null &&
      now.difference(backgroundedAt) > backgroundLimit;

  void _setElapsed(DateTime start, DateTime end) {
    final elapsed = end.difference(start).inSeconds;
    _counter.setElapsedSeconds(elapsed < 0 ? 0 : elapsed);
  }
}
