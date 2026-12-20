import 'package:flutter/foundation.dart';

import '../data/energy_check_in.dart';
import '../data/steady_repository.dart';
import '../data/tiny_action.dart';
import 'compassion_copy.dart';
import 'energy_rules.dart';

class SteadyController extends ChangeNotifier {
  SteadyController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final SteadyRepository _repo;
  final DateTime Function() _clock;

  List<EnergyCheckIn> _checkIns = const [];
  List<TinyAction> _actions = const [];
  EnergyMode _mode = EnergyMode.okay;
  int _seed = 0;

  List<EnergyCheckIn> get checkIns => List.unmodifiable(_checkIns);
  EnergyMode get mode => _mode;
  int get actionLimit => _mode.maxActions;
  int get doneToday => _actions.where((a) => a.done).length;
  String get compassion => compassionLine(_mode, _seed);
  int get remainingSlots => actionLimit - visibleActions.length;

  EnergyCheckIn? get todayCheckIn {
    final now = _clock();
    for (var i = _checkIns.length - 1; i >= 0; i--) {
      final c = _checkIns[i];
      if (c.at.year == now.year &&
          c.at.month == now.month &&
          c.at.day == now.day) {
        return c;
      }
    }
    return null;
  }

  List<TinyAction> get visibleActions => [
        ..._actions.where((a) => !a.done),
        ..._actions.where((a) => a.done),
      ].take(actionLimit).toList();

  Future<void> load() async {
    _checkIns = await _repo.loadCheckIns();
    _actions = await _repo.loadActions();
    final today = todayCheckIn;
    if (today != null) _mode = modeFor(today.level);
    notifyListeners();
  }

  Future<void> checkIn(int level) async {
    if (level < 1 || level > 3) return;
    _mode = modeFor(level);
    _seed++;
    _checkIns = [..._checkIns, EnergyCheckIn(level: level, at: _clock())];
    await _repo.saveCheckIns(_checkIns);
    notifyListeners();
  }

  Future<void> addAction(String text) async {
    final clean = text.trim();
    if (clean.isEmpty || clean.length > 80) return;
    if (visibleActions.length >= actionLimit) return;
    _actions = [
      ..._actions,
      TinyAction(id: '${_clock().microsecondsSinceEpoch}-${_actions.length}', text: clean),
    ];
    await _repo.saveActions(_actions);
    notifyListeners();
  }

  Future<void> toggleAction(String id) async {
    _actions = [
      for (final a in _actions)
        if (a.id == id)
          a.copyWith(done: !a.done, doneAt: a.done ? null : _clock())
        else
          a,
    ];
    await _repo.saveActions(_actions);
    notifyListeners();
  }
}
