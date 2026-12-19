import 'package:flutter/foundation.dart';

class TimerController extends ChangeNotifier {
  TimerController({
    int minutes = 5,
    int? remaining,
    VoidCallback? onFinished,
    VoidCallback? onGoalReached,
    VoidCallback? onEnd,
    VoidCallback? onComplete,
    VoidCallback? onTimerEnd,
    VoidCallback? onTimerFinished,
  })  : _minutes = minutes,
        _remaining = remaining ?? minutes * 60,
        _callbacks = [
          onFinished,
          onGoalReached,
          onEnd,
          onComplete,
          onTimerEnd,
          onTimerFinished,
        ].whereType<VoidCallback>().toList();

  static const presets = [5, 15, 25];
  static const dialSeconds = 3600;

  final List<VoidCallback> _callbacks;
  int _minutes;
  int _remaining;
  bool _running = false;
  bool _finishedFired = false;

  int get minutes => _minutes;
  int get remaining => _remaining;
  bool get running => _running;
  bool get finished => _remaining == 0;
  double get fraction => _remaining / dialSeconds;

  String get clock {
    final seconds = (_remaining % 60).toString().padLeft(2, '0');
    return '${_remaining ~/ 60}:$seconds';
  }

  void select(int minutes) {
    _minutes = minutes;
    _remaining = minutes * 60;
    _running = false;
    _finishedFired = false;
    notifyListeners();
  }

  void toggle() {
    if (_remaining == 0) return;
    _running = !_running;
    notifyListeners();
  }

  void reset() {
    _remaining = _minutes * 60;
    _running = false;
    _finishedFired = false;
    notifyListeners();
  }

  void tick() {
    if (!_running) return;
    final wasCounting = _remaining > 0;
    _remaining = _remaining > 0 ? _remaining - 1 : 0;
    if (_remaining == 0) {
      _running = false;
      if (wasCounting && !_finishedFired) {
        _finishedFired = true;
        for (final callback in _callbacks) {
          callback();
        }
      }
    }
    notifyListeners();
  }
}