import 'package:flutter/foundation.dart';

import '../data/routine.dart';
import '../data/routine_repository.dart';
import '../data/routine_step.dart';
import 'habit_log_rules.dart';
import 'routine_rules.dart';

class RoutinesController extends ChangeNotifier {
  RoutinesController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final RoutineRepository _repository;
  final DateTime Function() _clock;

  List<Routine> _routines = const [];
  Map<int, Set<int>> _ticks = {};
  int _lastId = 0;

  List<Routine> get routines => _routines;

  Routine? routine(int id) {
    for (final r in _routines) {
      if (r.id == id) return r;
    }
    return null;
  }

  Future<void> load() async {
    _routines = await _repository.loadRoutines();
    _ticks = await _repository.loadTicks();
    for (final r in _routines) {
      if (r.id > _lastId) _lastId = r.id;
      for (final s in r.steps) {
        if (s.id > _lastId) _lastId = s.id;
      }
    }
    notifyListeners();
  }

  int _newId() {
    final t = (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;
    final id = t > _lastId ? t : _lastId + 1;
    _lastId = id;
    return id;
  }

  Future<int?> addRoutine(String name) async {
    final clean = cleanRoutineName(name);
    if (clean == null) return null;
    final r = Routine(id: _newId(), name: clean);
    _routines = [..._routines, r];
    await _repository.saveRoutines(_routines);
    notifyListeners();
    return r.id;
  }

  Future<void> deleteRoutine(int id) async {
    _routines = [for (final r in _routines) if (r.id != id) r];
    await _repository.saveRoutines(_routines);
    notifyListeners();
  }

  Future<bool> addStep(int routineId, String text) async {
    final clean = cleanStepText(text);
    final current = routine(routineId);
    if (clean == null || current == null) return false;
    final next = withAddedStep(current, RoutineStep(id: _newId(), text: clean));
    if (next == null) return false;
    return _replace(next);
  }

  Future<bool> moveStep(int routineId, int stepId, int delta) async {
    final current = routine(routineId);
    if (current == null) return false;
    final from = current.steps.indexWhere((s) => s.id == stepId);
    final next = moveStepTo(current, from, from + delta);
    if (identical(next, current)) return false;
    return _replace(next);
  }

  Future<bool> deleteStep(int routineId, int stepId) async {
    final current = routine(routineId);
    if (current == null) return false;
    final next = withoutStep(current, stepId);
    if (identical(next, current)) return false;
    return _replace(next);
  }

  Future<void> toggleStep(int stepId, {DateTime? date}) async {
    final day = dayOf(date ?? _clock()).millisecondsSinceEpoch;
    final next = toggledTick(_ticks[day] ?? const {}, stepId);
    _ticks = {..._ticks, day: next};
    await _repository.saveTicks(_ticks);
    notifyListeners();
  }

  Set<int> ticksFor({DateTime? date}) =>
      _ticks[dayOf(date ?? _clock()).millisecondsSinceEpoch] ?? const {};

  bool isDone(int routineId, {DateTime? date}) {
    final r = routine(routineId);
    return r != null && isRoutineDone(r, ticksFor(date: date));
  }

  Future<bool> _replace(Routine next) async {
    _routines = [for (final r in _routines) r.id == next.id ? next : r];
    await _repository.saveRoutines(_routines);
    notifyListeners();
    return true;
  }
}
