import 'package:flutter/foundation.dart';

import '../data/care_models.dart';
import '../data/care_repository.dart';
import 'care_defaults.dart';

class CareController extends ChangeNotifier {
  CareController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final CareRepository _repo;
  final DateTime Function() _clock;

  List<CareRoutine> _routines = const [];
  List<CareLogEntry> _log = const [];
  String? _refillIso;
  List<String> _windDownDone = const [];

  List<CareRoutine> get routines => _routines;
  String? get refillIso => _refillIso;
  List<String> get windDownDone => _windDownDone;

  Future<void> load() async {
    _routines = mergeDefaults(await _repo.loadRoutines());
    _log = await _repo.loadLog();
    final refill = await _repo.loadRefill();
    _refillIso = (refill == null || refill.isEmpty) ? null : refill;
    _windDownDone = await _repo.loadWindDownDone();
    notifyListeners();
  }

  Future<void> toggle(String id, bool enabled) async {
    _routines = [
      for (final r in _routines)
        if (r.id == id) r.copyWith(enabled: enabled) else r,
    ];
    await _repo.saveRoutines(_routines);
    notifyListeners();
  }

  Future<void> markDone(String id) async {
    _log = [..._log, CareLogEntry(routineId: id, at: _clock())];
    await _repo.saveLog(_log);
    notifyListeners();
  }

  DateTime? lastDone(String id) {
    for (var i = _log.length - 1; i >= 0; i--) {
      if (_log[i].routineId == id) return _log[i].at;
    }
    return null;
  }

  int todayCount(String id) {
    final now = _clock();
    return _log.where((e) {
      return e.routineId == id &&
          e.at.year == now.year &&
          e.at.month == now.month &&
          e.at.day == now.day;
    }).length;
  }

  Future<void> setRefill(DateTime? date) async {
    _refillIso = date?.toIso8601String();
    await _repo.saveRefill(_refillIso);
    notifyListeners();
  }

  Future<void> toggleWindDown(String step) async {
    _windDownDone = _windDownDone.contains(step)
        ? _windDownDone.where((s) => s != step).toList()
        : [..._windDownDone, step];
    await _repo.saveWindDownDone(_windDownDone);
    notifyListeners();
  }
}
