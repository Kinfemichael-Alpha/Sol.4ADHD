import '../../../core/storage/key_value_store.dart';

class ConfirmRepository {
  ConfirmRepository(this._store);

  static const key = 'did_it.last';

  final KeyValueStore _store;

  Future<Map<String, DateTime>> load() async {
    await _store.refresh();
    final result = <String, DateTime>{};
    for (final line in await _store.readList(key)) {
      final parts = line.split('|');
      final ms = parts.length == 2 ? int.tryParse(parts[1]) : null;
      if (ms != null) result[parts[0]] = DateTime.fromMillisecondsSinceEpoch(ms);
    }
    return result;
  }

  Future<void> save(Map<String, DateTime> last) => _store.writeList(
        key,
        [for (final e in last.entries) '${e.key}|${e.value.millisecondsSinceEpoch}'],
      );
}
