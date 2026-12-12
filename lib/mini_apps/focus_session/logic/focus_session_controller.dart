import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/focus_session.dart';
import '../data/focus_session_repository.dart';

enum FocusPhase { idle, working, breakTime }

enum FocusTimerState { running, paused }

class FocusSessionController extends ChangeNotifier {
  FocusSessionController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final FocusSessionRepository _repository;
  final DateTime Function() _clock;

  // Timer settings
  int workMinutes = 25;
  int breakMinutes = 5;
  int longBreakMinutes = 15;
  int sessionsBeforeLongBreak = 4;

  // Current state
  FocusPhase phase = FocusPhase.idle;
  FocusTimerState timerState = FocusTimerState.paused;
  int _secondsRemaining = 0;
  int _completedInCycle = 0;
  String _currentTask = '';
  Timer? _timer;

  List<FocusSession> _history = const [];

  List<FocusSession> get history => List.unmodifiable(_history);
  String get currentTask => _currentTask;
  int get secondsRemaining => _secondsRemaining;
  int get completedInCycle => _completedInCycle;
  bool get isRunning => timerState == FocusTimerState.running && _timer != null;

  String get timeDisplay {
    final m = _secondsRemaining ~/ 60;
    final s = _secondsRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get progress {
    if (phase == FocusPhase.idle) return 0;
    final total = phase == FocusPhase.working
        ? workMinutes * 60
        : (_isLongBreak() ? longBreakMinutes : breakMinutes) * 60;
    if (total == 0) return 0;
    return 1 - (_secondsRemaining / total);
  }

  bool _isLongBreak() =>
      _completedInCycle > 0 && _completedInCycle % sessionsBeforeLongBreak == 0;

  Future<void> load() async {
    _history = await _repository.load();
    notifyListeners();
  }

  void setTask(String task) {
    _currentTask = task.trim();
    notifyListeners();
  }

  void setWorkMinutes(int minutes) {
    if (phase == FocusPhase.idle) {
      workMinutes = minutes.clamp(5, 120);
      notifyListeners();
    }
  }

  void setBreakMinutes(int minutes) {
    if (phase == FocusPhase.idle) {
      breakMinutes = minutes.clamp(1, 60);
      notifyListeners();
    }
  }

  void startWork() {
    if (_currentTask.isEmpty) return;
    phase = FocusPhase.working;
    timerState = FocusTimerState.running;
    _secondsRemaining = workMinutes * 60;
    _startTimer();
    notifyListeners();
  }

  void startBreak() {
    phase = FocusPhase.breakTime;
    timerState = FocusTimerState.running;
    _secondsRemaining =
        (_isLongBreak() ? longBreakMinutes : breakMinutes) * 60;
    _startTimer();
    notifyListeners();
  }

  void pause() {
    _timer?.cancel();
    _timer = null;
    timerState = FocusTimerState.paused;
    notifyListeners();
  }

  void resume() {
    if (phase == FocusPhase.idle) return;
    timerState = FocusTimerState.running;
    _startTimer();
    notifyListeners();
  }

  void skip() {
    _timer?.cancel();
    _timer = null;
    if (phase == FocusPhase.working) {
      _completeWork();
    } else {
      _reset();
    }
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _reset();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (_secondsRemaining > 0) {
      _secondsRemaining--;
      notifyListeners();
    } else {
      _timer?.cancel();
      _timer = null;
      if (phase == FocusPhase.working) {
        _completeWork();
      } else {
        _reset();
      }
    }
  }

  void _completeWork() async {
    final session = FocusSession(
      id: _newId(),
      taskName: _currentTask,
      startedAt: _clock(),
      durationMinutes: workMinutes,
      completed: true,
    );
    _history = [..._history, session];
    await _repository.save(_history);
    _completedInCycle++;
    _currentTask = '';
    startBreak();
  }

  void _reset() {
    phase = FocusPhase.idle;
    timerState = FocusTimerState.paused;
    _secondsRemaining = 0;
    _currentTask = '';
    notifyListeners();
  }

  List<FocusSession> get todaySessions {
    final today = FocusSession.dateOnly(_clock());
    return _history
        .where((s) => FocusSession.dateOnly(s.startedAt) == today)
        .toList();
  }

  int get todayFocusMinutes {
    return todaySessions.fold(0, (sum, s) => sum + s.durationMinutes);
  }

  int _newId() => (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
