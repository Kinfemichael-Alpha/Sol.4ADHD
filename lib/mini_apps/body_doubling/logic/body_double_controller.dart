import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/body_double_session.dart';
import '../data/body_double_repository.dart';

enum PartnerState { idle, waiting, active, finished }

class BodyDoubleController extends ChangeNotifier {
  BodyDoubleController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final BodyDoubleRepository _repository;
  final DateTime Function() _clock;

  PartnerState state = PartnerState.idle;
  String _task = '';
  int _durationMinutes = 30;
  int _secondsRemaining = 0;
  Timer? _timer;
  int _elapsedSeconds = 0;

  List<BodyDoubleSession> _history = const [];

  List<BodyDoubleSession> get history => List.unmodifiable(_history);
  String get task => _task;
  int get durationMinutes => _durationMinutes;
  int get secondsRemaining => _secondsRemaining;
  bool get isActive => state == PartnerState.active;

  String get timeDisplay {
    final m = _secondsRemaining ~/ 60;
    final s = _secondsRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String get elapsedDisplay {
    final m = _elapsedSeconds ~/ 60;
    final s = _elapsedSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String get partnerMessage {
    switch (state) {
      case PartnerState.idle:
        return 'Tell me what you\'ll work on.';
      case PartnerState.waiting:
        return 'Great! I\'ll be right here with you.';
      case PartnerState.active:
        return _elapsedSeconds < 60
            ? 'Started! I\'m here too. 🌟'
            : _elapsedSeconds < 300
                ? 'You\'re doing great. Keep going!'
                : _elapsedSeconds < 600
                    ? 'Halfway there. You\'ve got this.'
                    : 'Almost done. So proud of you.';
      case PartnerState.finished:
        return 'Done! That was amazing.';
    }
  }

  Future<void> load() async {
    _history = await _repository.load();
    notifyListeners();
  }

  void setTask(String value) {
    _task = value.trim();
    notifyListeners();
  }

  void setDuration(int minutes) {
    _durationMinutes = minutes.clamp(5, 120);
    notifyListeners();
  }

  void startSession() {
    if (_task.isEmpty) return;
    state = PartnerState.waiting;
    notifyListeners();
    // Brief encouragement delay then start
    Timer(const Duration(seconds: 2), () {
      state = PartnerState.active;
      _secondsRemaining = _durationMinutes * 60;
      _elapsedSeconds = 0;
      _startTimer();
      notifyListeners();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (_secondsRemaining > 0) {
      _secondsRemaining--;
      _elapsedSeconds++;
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

  void finishEarly() {
    _complete();
  }

  void _complete() async {
    _timer?.cancel();
    _timer = null;
    state = PartnerState.finished;
    final session = BodyDoubleSession(
      id: _newId(),
      task: _task,
      startedAt: _clock(),
      durationMinutes: _elapsedSeconds ~/ 60,
      completed: true,
    );
    _history = [..._history, session];
    await _repository.save(_history);
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _timer = null;
    state = PartnerState.idle;
    _task = '';
    _secondsRemaining = 0;
    _elapsedSeconds = 0;
    notifyListeners();
  }

  List<BodyDoubleSession> get recentSessions {
    final sorted = List<BodyDoubleSession>.from(_history);
    sorted.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return sorted.take(10).toList();
  }

  int _newId() => (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
