import 'dart:convert';

import '../../../core/storage/key_value_store.dart';

/// Stores the daily energy rating under `habits.energy` as day -> level.
class EnergyRepository {
  EnergyRepository(this._store);

  static const key = 'habits.energy';

  final KeyValueStore _store;

  Future<Map<String, int>> loadAll() async {
    await _store.refresh();
    final raw = await _store.readString(key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in map.entries)
          if (e.value is int && (e.value == 1 || e.value == 2 || e.value == 3))
            e.key: e.value as int,
      };
    } catch (_) {
      return {};
    }
  }

  Future<void> saveAll(Map<String, int> values) =>
      _store.writeString(key, jsonEncode(values));
}
