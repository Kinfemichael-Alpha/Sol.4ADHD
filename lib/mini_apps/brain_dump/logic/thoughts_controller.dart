import 'package:flutter/foundation.dart';

import '../data/thought_repository.dart';

class ThoughtsController extends ChangeNotifier {
  ThoughtsController(this._repository);

  final ThoughtRepository _repository;
  List<String> _thoughts = const [];

  List<String> get thoughts => _thoughts;

  Future<void> load() async {
    _thoughts = await _repository.load();
    notifyListeners();
  }

  Future<void> add(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return;
    _thoughts = [clean, ..._thoughts];
    await _repository.save(_thoughts);
    notifyListeners();
  }

  Future<void> removeAt(int index) async {
    if (index < 0 || index >= _thoughts.length) return;
    _thoughts = [..._thoughts]..removeAt(index);
    await _repository.save(_thoughts);
    notifyListeners();
  }
}
