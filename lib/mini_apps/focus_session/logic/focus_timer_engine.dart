import 'dart:async';

import 'package:flutter/foundation.dart';

import 'focus_phase.dart';
import 'focus_timer_settings.dart';
import 'focus_timer_state.dart';

class FocusTimerEngine extends ChangeNotifier {
  FocusTimerSettings settings = const FocusTimerSettings();
  FocusPhase phase = FocusPhase.idle;
  FocusTimerState timerState = FocusTimerState.paused;
  int secondsRemaining = 0;
  int completedInCycle = 0;
  String currentTask = '';

  Timer? _timer;

  void Function(String task, int minutes)? onWorkCompleted;

  bool get isRunning =>
      timerState == FocusTimerState.running && _timer != null;
  bool get isLongBreak => settings.isLongBreak(completedInCycle);
  int get breakLengthMinutes => settings.breakLengthFor(completedInCycle);

  void setTask(String task) {
    currentTask = task.trim();
    notifyListeners();
  }

  void startWork() {
    if (currentTask.isEmpty) return;
    phase = FocusPhase.working;
    timerState = FocusTimerState.running;
    secondsRemaining = settings.workMinutes * 60;
    _startTimer();
    notifyListeners();
  }

  void startBreak() {
    phase = FocusPhase.breakTime;
    timerState = FocusTimerState.running;
    secondsRemaining = breakLengthMinutes * 60;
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
    if (secondsRemaining > 0) {
      secondsRemaining--;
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

  void _completeWork() {
    final task = currentTask;
    final minutes = settings.workMinutes;
    completedInCycle++;
    currentTask = '';
    onWorkCompleted?.call(task, minutes);
    startBreak();
  }

  void _reset() {
    phase = FocusPhase.idle;
    timerState = FocusTimerState.paused;
    secondsRemaining = 0;
    currentTask = '';
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
