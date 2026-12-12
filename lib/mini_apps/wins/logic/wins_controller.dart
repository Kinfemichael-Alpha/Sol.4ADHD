import 'package:flutter/foundation.dart';

import '../../../core/ids/unique_id.dart';
import '../data/win.dart';
import '../data/win_repository.dart';

enum AddWinResult { added, empty, tooLong, dayFull }

class WinsController extends ChangeNotifier {
  WinsController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final WinRepository _repository;
  final DateTime Function() _clock;

  List<Win> _items = const [];
  int _idSeq = 0;

  DateTime get today => Win.dateOnly(_clock());

  Future<void> load() async {
    _items = await _repository.load();
    notifyListeners();
  }

  List<Win> winsForDay(DateTime day) {
    final d = Win.dateOnly(day);
    final list = _items.where((w) => Win.dateOnly(w.day) == d).toList();
    list.sort((a, b) => b.id.compareTo(a.id));
    return list;
  }

  List<Win> get todayWins => winsForDay(today);

  bool get canAddToday => todayWins.length < 3;

  Future<AddWinResult> add(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return AddWinResult.empty;
    if (clean.length > 200) return AddWinResult.tooLong;
    if (!canAddToday) return AddWinResult.dayFull;
    final win = Win(id: _newId(), text: clean, day: today);
    _items = [..._items, win];
    await _repository.save(_items);
    notifyListeners();
    return AddWinResult.added;
  }

  Future<void> delete(int id) async {
    _items = _items.where((w) => w.id != id).toList();
    await _repository.save(_items);
    notifyListeners();
  }

  List<DateTime> last7Days() => [
        for (var i = 0; i < 7; i++) today.subtract(Duration(days: i)),
      ];

  Map<DateTime, List<Win>> winsByDay() {
    final map = <DateTime, List<Win>>{};
    for (final w in _items) {
      final day = Win.dateOnly(w.day);
      (map[day] ??= []).add(w);
    }
    for (final entry in map.entries) {
      entry.value.sort((a, b) => b.id.compareTo(a.id));
    }
    return Map.unmodifiable(map);
  }

  int _newId() => nextUniqueId(_clock(), _idSeq++, _items.map((w) => w.id));
}
