import 'package:flutter/foundation.dart';

import 'move_session.dart';

class MoveCounter extends ChangeNotifier {
  MoveCounter({
    int goal = 10,
    int? minutes,
    MoveGoalUnit unit = MoveGoalUnit.count,
    DateTime Function()? clock,
  })  : goal = minutes ?? goal,
        unit = minutes == null ? unit : MoveGoalUnit.minutes,
        _clock = clock;

  int goal;
  MoveGoalUnit unit;
  int count = 0;
  int elapsedSeconds = 0;
  bool running = false;

  final DateTime Function()? _clock;
  DateTime? _lastTick;

  bool get finished {
    if (unit == MoveGoalUnit.minutes) {
      return elapsedSeconds >= goal * 60;
    }
    return goal > 0 && count >= goal;
  }

  int get remainingSeconds {
    if (unit != MoveGoalUnit.minutes) return 0;
    final remaining = goal * 60 - elapsedSeconds;
    return remaining < 0 ? 0 : remaining;
  }

  String get clockText {
    final seconds = remainingSeconds % 60;
    final minutes = remainingSeconds ~/ 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  String get elapsedClockText {
    final minutes = elapsedSeconds ~/ 60;
    final seconds = elapsedSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  void setElapsedSeconds(int seconds) {
    elapsedSeconds = seconds < 0 ? 0 : seconds;
    if (elapsedSeconds > goal * 60) elapsedSeconds = goal * 60;
    if (finished) running = false;
    notifyListeners();
  }

  void increment() {
    if (finished) return;
    count += 1;
    notifyListeners();
  }

  void undo() {
    if (count == 0) return;
    count -= 1;
    notifyListeners();
  }

  void start() {
    if (finished) return;
    running = true;
    _lastTick = _clock?.call();
    notifyListeners();
  }

  void pause() {
    running = false;
    _lastTick = null;
    notifyListeners();
  }

  void tick() {
    if (!running) return;
    if (unit == MoveGoalUnit.minutes) {
      if (_clock == null) {
        elapsedSeconds += 1;
      } else {
        final now = _clock.call();
        if (_lastTick != null) {
          elapsedSeconds += now.difference(_lastTick!).inSeconds;
          if (elapsedSeconds > goal * 60) elapsedSeconds = goal * 60;
        }
        _lastTick = now;
      }
    }
    if (finished) running = false;
    notifyListeners();
  }

  void reset() {
    count = 0;
    elapsedSeconds = 0;
    running = false;
    _lastTick = null;
    notifyListeners();
  }
}
