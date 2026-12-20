import '../../../core/storage/key_value_store.dart';

/// Remembers the lengths of finished timers on this phone only.
class DurationMemory {
  DurationMemory(this._store);

  static const key = 'visual_timer.finished';
  static const keep = 10;
  static const minSamples = 3;

  final KeyValueStore _store;

  Future<List<int>> load() async {
    final raw = await _store.readList(key);
    return raw.map(int.tryParse).whereType<int>().where((m) => m > 0).toList();
  }

  Future<void> record(int minutes) async {
    if (minutes <= 0) return;
    final all = [...await load(), minutes];
    final start = all.length > keep ? all.length - keep : 0;
    await _store.writeList(key, [for (final m in all.sublist(start)) '$m']);
  }
}

/// Median of finished lengths, or null until there are enough samples.
int? typicalMinutes(List<int> minutes) {
  if (minutes.length < DurationMemory.minSamples) return null;
  final sorted = [...minutes]..sort();
  return sorted[sorted.length ~/ 2];
}
