import 'package:flutter/foundation.dart';

import '../../../core/ids/unique_id.dart';
import '../data/today_item.dart';
import '../data/today_repository.dart';

enum AddTodayResult { added, empty, tooLong, dayFull }

class TodayController extends ChangeNotifier {
  TodayController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final TodayRepository _repository;
  final DateTime Function() _clock;

  List<TodayItem> _items = const [];
  int _idSeq = 0;

  DateTime get today => TodayItem.dateOnly(_clock());

  Future<void> load() async {
    final loaded = await _repository.load();
    // Drop items from previous days so the list never grows forever.
    _items = loaded
        .where((i) => TodayItem.dateOnly(i.createdAt) == today)
        .toList();
    if (_items.length != loaded.length) await _repository.save(_items);
    notifyListeners();
  }

  List<TodayItem> get todayItems {
    final list = _items.where((i) => TodayItem.dateOnly(i.createdAt) == today).toList();
    list.sort((a, b) {
      if (a.done != b.done) return a.done ? 1 : -1;
      return a.id.compareTo(b.id);
    });
    return list;
  }

  List<TodayItem> get pendingItems => todayItems.where((i) => !i.done).toList();
  List<TodayItem> get doneItems => todayItems.where((i) => i.done).toList();

  bool get canAddMore => pendingItems.length < 3;
  int get remainingSlots => 3 - pendingItems.length;

  Future<AddTodayResult> add(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return AddTodayResult.empty;
    if (clean.length > 200) return AddTodayResult.tooLong;
    if (!canAddMore) return AddTodayResult.dayFull;
    final item = TodayItem(id: _newId(), text: clean, createdAt: today);
    _items = [..._items, item];
    await _repository.save(_items);
    notifyListeners();
    return AddTodayResult.added;
  }

  Future<void> toggle(TodayItem item) async {
    final done = !item.done;
    final updated = TodayItem(
      id: item.id,
      text: item.text,
      createdAt: item.createdAt,
      done: done,
      doneAt: done ? _clock() : null,
    );
    _items = _items.map((i) => i.id == item.id ? updated : i).toList();
    await _repository.save(_items);
    notifyListeners();
  }

  Future<void> delete(int id) async {
    _items = _items.where((i) => i.id != id).toList();
    await _repository.save(_items);
    notifyListeners();
  }

  Future<void> clearDone() async {
    _items = _items.where((i) => !(i.done && TodayItem.dateOnly(i.createdAt) == today)).toList();
    await _repository.save(_items);
    notifyListeners();
  }

  String get summaryText {
    final done = doneItems.length;
    final total = todayItems.length;
    if (total == 0) return 'Nothing planned yet.';
    if (done == 0) return '$total thing${total == 1 ? '' : 's'} planned today.';
    if (done == total) return 'All $total done! Amazing.';
    return '$done of $total done.';
  }

  int _newId() => nextUniqueId(_clock(), _idSeq++, _items.map((i) => i.id));
}
