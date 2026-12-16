import 'dart:convert';

import '../../../core/storage/key_value_store.dart';
import 'routine.dart';

class RoutineRepository {
  RoutineRepository(this._store);

  static const routinesKey = 'habits.routines';
  static const ticksKey = 'habits.routine_ticks';

  final KeyValueStore _store;

  Future<List<Routine>> loadRoutines() async {
    await _store.refresh();
    final raw = await _store.readList(routinesKey);
    return raw.map(Routine.decode).whereType<Routine>().toList();
  }

  Future<void> saveRoutines(List<Routine> routines) =>
      _store.writeList(routinesKey, [for (final r in routines) r.encode()]);

  Future<Map<int, Set<int>>> loadTicks() async {
    final raw = await _store.readString(ticksKey);
    if (raw == null) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final ticks = <int, Set<int>>{};
      for (final e in map.entries) {
        final day = int.tryParse(e.key);
        if (day == null || e.value is! List) continue;
        ticks[day] = {
          for (final id in e.value as List)
            if (id is int) id,
        };
      }
      return ticks;
    } catch (_) {
      return {};
    }
  }

  Future<void> saveTicks(Map<int, Set<int>> ticks) => _store.writeString(
        ticksKey,
        jsonEncode({
          for (final e in ticks.entries) '${e.key}': e.value.toList(),
        }),
      );
}
