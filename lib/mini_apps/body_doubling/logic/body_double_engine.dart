import 'dart:async';

import 'package:flutter/foundation.dart';

import 'clock_format.dart';
import 'partner_message.dart';
import 'partner_state.dart';

class BodyDoubleEngine extends ChangeNotifier {
  BodyDoubleEngine({this.startDelay = const Duration(seconds: 2)});

  final Duration startDelay;

  PartnerState state = PartnerState.idle;
  String task = '';
  int durationMinutes = 30;
  int secondsRemaining = 0;
  int elapsedSeconds = 0;

  Timer? _timer;
  Timer? _startDelayTimer;

  void Function(String task, int durationMinutes)? onFinished;

  bool get isActive => state == PartnerState.active;
  String get timeDisplay => formatClock(secondsRemaining);
  String get elapsedDisplay => formatClock(elapsedSeconds);
  String get partnerMessage => partnerMessageFor(state, elapsedSeconds);

  void setTask(String value) {
    task = value.trim();
    notifyListeners();
  }

  void setDuration(int minutes) {
    durationMinutes = minutes.clamp(5, 120).toInt();
    notifyListeners();
  }

  void startSession() {
    if (task.isEmpty) return;
    state = PartnerState.waiting;
    notifyListeners();
    _startDelayTimer = Timer(startDelay, _begin);
  }

  void _begin() {
    state = PartnerState.active;
    secondsRemaining = durationMinutes * 60;
    elapsedSeconds = 0;
    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (secondsRemaining > 0) {
      secondsRemaining--;
      elapsedSeconds++;
      notifyListeners();
    } else {
      _complete();
    }
  }

  void pause() {
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  void resume() {
    if (state != PartnerState.active) return;
    _startTimer();
    notifyListeners();
  }

  void finishEarly() => _complete();

  void _complete() {
    _timer?.cancel();
    _timer = null;
    _startDelayTimer?.cancel();
    _startDelayTimer = null;
    state = PartnerState.finished;
    onFinished?.call(task, elapsedSeconds ~/ 60);
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _timer = null;
    _startDelayTimer?.cancel();
    _startDelayTimer = null;
    state = PartnerState.idle;
    task = '';
    secondsRemaining = 0;
    elapsedSeconds = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _startDelayTimer?.cancel();
    super.dispose();
  }
}
