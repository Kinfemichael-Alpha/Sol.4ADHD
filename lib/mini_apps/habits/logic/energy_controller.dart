import 'package:flutter/foundation.dart';

import '../data/energy_repository.dart';
import 'energy_mode.dart';
import 'habit_log_rules.dart';

/// Holds the daily energy rating (1 low, 2 medium, 3 high, or not set).
class LowEnergyController extends ChangeNotifier {
  LowEnergyController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final EnergyRepository _repository;
  final DateTime Function() _clock;

  Map<String, int> _byDay = {};

  int? get today => energyFor();

  String _key(DateTime date) => dayOf(date).millisecondsSinceEpoch.toString();

  int? energyFor({DateTime? date}) => _byDay[_key(date ?? _clock())];

  Future<void> load() async {
    _byDay = await _repository.loadAll();
    notifyListeners();
  }

  /// Sets the rating for the day. A null or invalid value clears it.
  Future<void> setEnergy(int? value, {DateTime? date}) async {
    final key = _key(date ?? _clock());
    final clean = cleanEnergy(value);
    if (clean == null) {
      _byDay.remove(key);
    } else {
      _byDay[key] = clean;
    }
    await _repository.saveAll(_byDay);
    notifyListeners();
  }
}
