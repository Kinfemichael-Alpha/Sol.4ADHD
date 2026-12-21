import 'dart:async';

import 'package:flutter/foundation.dart';

class FocusTimerController extends ChangeNotifier {
  FocusTimerController({int minutes = 15, this.onFinished})
      : _minutes = minutes,
        _remaining = minutes * 60;

  final VoidCallback? onFinished;

  Timer? _ticker;
  int _minutes;
  int _remaining;
  bool _running = false;
  bool _finished = false;

  int get minutes => _minutes;
  int get remaining => _remaining;
  bool get running => _running;
  bool get finished => _finished;
  double get fraction => _minutes == 0 ? 0 : _remaining / (_minutes * 60);

  String get clock {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void select(int value) {
    pause();
    _minutes = value;
    _remaining = value * 60;
    _finished = false;
    notifyListeners();
  }

  void toggle() => running ? pause() : start();

  void start() {
    if (_running || _finished) return;
    _running = true;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
    notifyListeners();
  }

  void pause() {
    _running = false;
    _ticker?.cancel();
    _ticker = null;
    notifyListeners();
  }

  void reset() {
    pause();
    _remaining = _minutes * 60;
    _finished = false;
    notifyListeners();
  }

  void tick() {
    if (!_running) return;
    if (_remaining > 0) _remaining--;
    if (_remaining == 0) {
      _running = false;
      _ticker?.cancel();
      _ticker = null;
      _finished = true;
      onFinished?.call();
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
