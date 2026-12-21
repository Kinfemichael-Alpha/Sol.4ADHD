import 'package:flutter/foundation.dart';

import '../data/action_check.dart';
import '../data/finder_item.dart';
import '../data/finder_repository.dart';
import 'finder_defaults.dart';

class FinderController extends ChangeNotifier {
  FinderController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final FinderRepository _repo;
  final DateTime Function() _clock;

  List<FinderItem> _items = const [];
  List<ActionCheck> _checks = const [];

  List<FinderItem> get items => List.unmodifiable(_items);
  List<ActionCheck> get checks => List.unmodifiable(_checks);

  Future<void> load() async {
    _items = await _repo.loadItems();
    _checks = mergeFinderDefaults(await _repo.loadChecks());
    notifyListeners();
  }

  Future<void> addItem({
    required String label,
    required String note,
    String? photoPath,
  }) async {
    final item = FinderItem(
      id: 'item-${_clock().microsecondsSinceEpoch}',
      label: label.trim(),
      note: note.trim(),
      photoPath: photoPath?.trim().isEmpty == true ? null : photoPath?.trim(),
      savedAt: _clock(),
    );
    if (!item.valid) return;
    _items = [item, ..._items];
    await _repo.saveItems(_items);
    notifyListeners();
  }

  Future<void> removeItem(String id) async {
    _items = [for (final item in _items) if (item.id != id) item];
    await _repo.saveItems(_items);
    notifyListeners();
  }

  Future<void> toggleCheck(String id) async {
    final index = _checks.indexWhere((check) => check.id == id);
    if (index < 0) return;
    final current = _checks[index];
    _checks = [..._checks]..[index] =
        current.done ? current.clear() : current.mark(_clock());
    await _repo.saveChecks(_checks);
    notifyListeners();
  }
}
