import '../../../core/storage/key_value_store.dart';
import 'pad.dart';

/// Items per pad are edited by the user; ticks belong to one day only.
class PadRepository {
  PadRepository(this._store);

  static const itemsKey = 'launch.items';
  static const ticksKey = 'launch.ticks';

  final KeyValueStore _store;

  String dayKey(DateTime t) => '${t.year}-${t.month}-${t.day}';

  Future<Map<String, List<String>>> loadItems() async {
    await _store.refresh();
    final result = {for (final p in defaultPads) p.id: [...p.items]};
    for (final line in await _store.readList(itemsKey)) {
      final parts = line.split('|');
      if (parts.length < 2 || !result.containsKey(parts[0])) continue;
      result[parts[0]] = parts.sublist(1).where((i) => i.isNotEmpty).toList();
    }
    return result;
  }

  Future<void> saveItems(Map<String, List<String>> items) => _store.writeList(
        itemsKey,
        [for (final e in items.entries) [e.key, ...e.value].join('|')],
      );

  /// Ticks from other days are ignored, so every day starts fresh.
  Future<Set<String>> loadTicks(DateTime now) async {
    final today = dayKey(now);
    final result = <String>{};
    for (final line in await _store.readList(ticksKey)) {
      final i = line.indexOf('#');
      if (i > 0 && line.substring(0, i) == today) result.add(line.substring(i + 1));
    }
    return result;
  }

  Future<void> saveTicks(Set<String> ticks, DateTime now) =>
      _store.writeList(ticksKey, [for (final t in ticks) '${dayKey(now)}#$t']);
}
