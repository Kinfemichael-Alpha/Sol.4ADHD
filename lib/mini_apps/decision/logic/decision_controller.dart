import 'package:flutter/foundation.dart';

import '../data/decision.dart';
import '../data/decision_repository.dart';
import 'decision_defaults.dart';

class DecisionController extends ChangeNotifier {
  DecisionController(this._repo);

  final DecisionRepository _repo;
  List<Decision> _items = const [];

  List<Decision> get items => List.unmodifiable(_items);

  Future<void> load() async {
    _items = mergeDecisionDefaults(await _repo.load());
    notifyListeners();
  }

  Future<void> setUsual(String id, String? option) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) return;
    final decision = _items[index];
    final value = option?.trim() ?? '';
    final usual = value.isEmpty || !decision.options.contains(value)
        ? null
        : value;
    _items = [..._items]..[index] = decision.withUsual(usual);
    await _repo.save(_items);
    notifyListeners();
  }

  Future<bool> add({
    required String question,
    required List<String> options,
  }) async {
    final clean = [
      for (final option in options) option.trim(),
    ].where((option) => option.isNotEmpty).take(3).toList();
    final item = Decision(
      id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
      question: question.trim(),
      options: clean,
    );
    if (!item.valid) return false;
    _items = [..._items, item];
    await _repo.save(_items);
    notifyListeners();
    return true;
  }
}
