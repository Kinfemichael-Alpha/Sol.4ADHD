import 'package:flutter/foundation.dart';

import '../data/body_double_repository.dart';
import '../data/body_double_session.dart';
import 'body_double_engine.dart';
import 'partner_state.dart';

class BodyDoubleController extends ChangeNotifier {
  BodyDoubleController(
    this._repository, {
    DateTime Function()? clock,
    Duration startDelay = const Duration(seconds: 2),
  }) : _clock = clock ?? DateTime.now {
    _engine = BodyDoubleEngine(startDelay: startDelay)
      ..onFinished = _recordFinished;
    _engine.addListener(_forwardChange);
  }

  final BodyDoubleRepository _repository;
  final DateTime Function() _clock;
  late final BodyDoubleEngine _engine;

  List<BodyDoubleSession> _history = const [];
  int _idSeq = 0;

  void _forwardChange() => notifyListeners();

  List<BodyDoubleSession> get history => List.unmodifiable(_history);
  PartnerState get state => _engine.state;
  String get task => _engine.task;
  int get durationMinutes => _engine.durationMinutes;
  int get secondsRemaining => _engine.secondsRemaining;
  bool get isActive => _engine.isActive;
  String get timeDisplay => _engine.timeDisplay;
  String get elapsedDisplay => _engine.elapsedDisplay;
  String get partnerMessage => _engine.partnerMessage;

  Future<void> load() async {
    _history = await _repository.load();
    notifyListeners();
  }

  void setTask(String value) => _engine.setTask(value);
  void setDuration(int minutes) => _engine.setDuration(minutes);
  void startSession() => _engine.startSession();
  void pause() => _engine.pause();
  void resume() => _engine.resume();
  void finishEarly() => _engine.finishEarly();
  void reset() => _engine.reset();

  List<BodyDoubleSession> get recentSessions {
    final sorted = List<BodyDoubleSession>.from(_history);
    sorted.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return sorted.take(10).toList();
  }

  Future<void> _recordFinished(String task, int minutes) async {
    final session = BodyDoubleSession(
      id: _newId(),
      task: task,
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
