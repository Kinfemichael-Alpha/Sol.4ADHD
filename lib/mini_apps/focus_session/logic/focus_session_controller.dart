import 'package:flutter/foundation.dart';

import '../data/focus_session.dart';
import '../data/focus_session_repository.dart';
import 'focus_phase.dart';
import 'focus_timer_engine.dart';

class FocusSessionController extends ChangeNotifier {
  FocusSessionController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now {
    _engine = FocusTimerEngine()..onWorkCompleted = _recordCompleted;
    _engine.addListener(_forwardChange);
  }

  final FocusSessionRepository _repository;
  final DateTime Function() _clock;
  late final FocusTimerEngine _engine;

  List<FocusSession> _history = const [];
  int _idSeq = 0;

  void _forwardChange() => notifyListeners();

  List<FocusSession> get history => List.unmodifiable(_history);
  FocusPhase get phase => _engine.phase;
  String get currentTask => _engine.currentTask;
  int get workMinutes => _engine.settings.workMinutes;
  int get breakMinutes => _engine.settings.breakMinutes;
  int get sessionsBeforeLongBreak => _engine.settings.sessionsBeforeLongBreak;
  int get secondsRemaining => _engine.secondsRemaining;
  int get completedInCycle => _engine.completedInCycle;
  bool get isRunning => _engine.isRunning;

  String get timeDisplay {
    final m = _engine.secondsRemaining ~/ 60;
    final s = _engine.secondsRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get progress {
    if (_engine.phase == FocusPhase.idle) return 0;
    final total = _engine.phase == FocusPhase.working
        ? _engine.settings.workMinutes * 60
        : _engine.breakLengthMinutes * 60;
    if (total == 0) return 0;
    return 1 - (_engine.secondsRemaining / total);
  }

  Future<void> load() async {
    _history = await _repository.load();
    notifyListeners();
  }

  void setTask(String task) => _engine.setTask(task);

  void setWorkMinutes(int minutes) {
    if (_engine.phase != FocusPhase.idle) return;
    _engine.settings = _engine.settings.withWork(minutes);
    notifyListeners();
  }

  void setBreakMinutes(int minutes) {
    if (_engine.phase != FocusPhase.idle) return;
    _engine.settings = _engine.settings.withBreak(minutes);
    notifyListeners();
  }

  void startWork() => _engine.startWork();
  void startBreak() => _engine.startBreak();
  void pause() => _engine.pause();
  void resume() => _engine.resume();
  void skip() => _engine.skip();
  void stop() => _engine.stop();

  List<FocusSession> get todaySessions {
    final today = FocusSession.dateOnly(_clock());
    final list = _history.where(
      (s) => FocusSession.dateOnly(s.startedAt) == today,
    );
    return list.toList();
  }

  int get todayFocusMinutes =>
      todaySessions.fold(0, (sum, s) => sum + s.durationMinutes);

  Future<void> _recordCompleted(String task, int minutes) async {
    final session = FocusSession(
      id: _newId(),
      taskName: task,
      startedAt: _clock(),
      durationMinutes: minutes,
      completed: true,
    );
    _history = [..._history, session];
    await _repository.save(_history);
    notifyListeners();
  }

  int _newId() {
    final base = (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;
    var id = base + _idSeq++;
    final used = _history.map((s) => s.id).toSet();
    while (used.contains(id)) {
      id++;
    }
    return id;
  }

  @override
  void dispose() {
    _engine.removeListener(_forwardChange);
    _engine.dispose();
    super.dispose();
  }
}
