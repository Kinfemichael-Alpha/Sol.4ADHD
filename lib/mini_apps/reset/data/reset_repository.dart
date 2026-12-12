import '../../../core/storage/key_value_store.dart';
import 'reset_entry.dart';

class ResetRepository {
  ResetRepository(this._store);

  static const key = 'reset.history';

  final KeyValueStore _store;

  Future<List<ResetEntry>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(ResetEntry.decode).whereType<ResetEntry>().toList();
  }

  Future<void> save(List<ResetEntry> entries) =>
      _store.writeList(key, [for (final e in entries) e.encode()]);
}
