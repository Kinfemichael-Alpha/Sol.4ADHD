import 'dart:async';

import 'package:flutter/foundation.dart';

import 'reset_guide.dart';

class ResetTimerController extends ChangeNotifier {
  ResetTimerController({this.seconds = resetSeconds}) : _remaining = seconds;

  final int seconds;
  Timer? _timer;
  int _remaining;
  bool _running = false;

  int get remaining => _remaining;
  bool get running => _running;
  String get cue => resetCue(_remaining);
  String get clock => clockText(_remaining);

  void start() {
    if (_running) return;
    if (_remaining <= 0) _remaining = seconds;
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
    notifyListeners();
  }

  void pause() {
    _running = false;
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  void reset() {
    pause();
    _remaining = seconds;
    notifyListeners();
  }

  void tick() {
    if (!_running) return;
    if (_remaining > 0) _remaining--;
    if (_remaining == 0) pause();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
