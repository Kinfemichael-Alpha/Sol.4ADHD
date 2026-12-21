import 'package:flutter/foundation.dart';

import '../data/pad.dart';
import '../data/pad_repository.dart';

class LaunchController extends ChangeNotifier {
  LaunchController(this._repo, {DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final PadRepository _repo;
  final DateTime Function() _clock;
  Map<String, List<String>> _items = {for (final p in defaultPads) p.id: [...p.items]};
  Set<String> _ticks = {};

  List<String> itemsOf(String padId) => _items[padId] ?? const [];
  bool isTicked(String padId, String item) => _ticks.contains('$padId:$item');
  int doneCount(String padId) => itemsOf(padId).where((i) => isTicked(padId, i)).length;

  Future<void> load() async {
    _items = await _repo.loadItems();
    _ticks = await _repo.loadTicks(_clock());
    notifyListeners();
  }

  Future<void> toggle(String padId, String item) async {
    final key = '$padId:$item';
    _ticks = _ticks.contains(key) ? ({..._ticks}..remove(key)) : {..._ticks, key};
    notifyListeners();
    await _repo.saveTicks(_ticks, _clock());
  }

  Future<void> addItem(String padId, String item) async {
    final clean = item.replaceAll('|', ' ').trim();
    if (clean.isEmpty || itemsOf(padId).contains(clean)) return;
    _items = {..._items, padId: [...itemsOf(padId), clean]};
    notifyListeners();
    await _repo.saveItems(_items);
  }

  Future<void> removeItem(String padId, String item) async {
    _items = {..._items, padId: [for (final i in itemsOf(padId)) if (i != item) i]};
    _ticks = {..._ticks}..remove('$padId:$item');
    notifyListeners();
    await _repo.saveItems(_items);
    await _repo.saveTicks(_ticks, _clock());
  }
}
