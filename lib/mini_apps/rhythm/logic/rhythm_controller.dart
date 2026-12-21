import 'package:flutter/foundation.dart';

import '../data/observation.dart';
import '../data/rhythm_repository.dart';
import 'rhythm_stats.dart';

class RhythmController extends ChangeNotifier {
  RhythmController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final RhythmRepository _repo;
  final DateTime Function() _clock;

  List<Observation> _items = const [];

  List<Observation> get observations => List.unmodifiable(_items);
  List<TaskStats> get stats => buildStats(_items);

  Future<void> load() async {
    _items = await _repo.load();
    notifyListeners();
  }

  Future<void> add({
    required String task,
    required int minutes,
    required int hour,
    required int snoozes,
  }) async {
    final now = _clock();
    final item = Observation(
      id: '${now.microsecondsSinceEpoch}-${_items.length}',
      task: task.trim(),
      minutes: minutes,
      hour: hour,
      snoozes: snoozes,
      at: now,
    );
    if (!item.valid) return;
    _items = [..._items, item];
    await _repo.save(_items);
    notifyListeners();
  }
}
