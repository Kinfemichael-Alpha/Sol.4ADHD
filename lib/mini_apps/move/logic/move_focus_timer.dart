import '../data/move_focus_repository.dart';
import '../data/move_focus_timer_snapshot.dart';

enum MoveFocusPhase { setup, running, complete }

class MoveFocusTimer {
  MoveFocusTimer(this._repository);

  static const minMinutes = 1;
  static const maxMinutes = 120;

  final MoveFocusRepository _repository;
  DateTime? _startedAt;
  int _minutes = 25;
  String task = '';
  MoveFocusPhase phase = MoveFocusPhase.setup;

  int get minutes => _minutes;

  int get remainingSeconds {
    if (phase != MoveFocusPhase.running || _startedAt == null) return 0;
    final remaining =
        _minutes * 60 - _repository.now.difference(_startedAt!).inSeconds;
    if (remaining <= 0) return 0;
    return remaining < _minutes * 60 ? remaining : _minutes * 60;
  }

  String get clockText {
    final seconds = remainingSeconds;
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  Future<bool> restore() async {
    final snapshot = await _repository.load();
    if (snapshot == null) return false;
    _apply(snapshot);
    refresh();
    return true;
  }

  bool selectMinutes(int value) {
    if (phase != MoveFocusPhase.setup ||
        value < minMinutes ||
        value > maxMinutes) {
      return false;
    }
    _minutes = value;
    return true;
  }

  Future<void> start({String task = ''}) async {
    if (phase != MoveFocusPhase.setup) return;
    _startedAt = _repository.now;
    this.task = task.trim();
    if (this.task.length > 100) this.task = this.task.substring(0, 100);
    phase = MoveFocusPhase.running;
    await _save();
  }

  void refresh() {
    if (phase == MoveFocusPhase.running && remainingSeconds == 0) {
      phase = MoveFocusPhase.complete;
    }
  }

  Future<void> anotherRound() async {
    if (phase != MoveFocusPhase.complete) return;
    _startedAt = _repository.now;
    phase = MoveFocusPhase.running;
    await _save();
  }

  Future<void> clear() async {
    _startedAt = null;
    task = '';
    phase = MoveFocusPhase.setup;
    await _repository.clear();
  }

  void _apply(MoveFocusTimerSnapshot snapshot) {
    _startedAt = snapshot.startedAt;
    _minutes = snapshot.minutes;
    task = snapshot.task;
    phase = MoveFocusPhase.running;
  }

  Future<void> _save() => _repository.save(_startedAt!, _minutes, task);
}
