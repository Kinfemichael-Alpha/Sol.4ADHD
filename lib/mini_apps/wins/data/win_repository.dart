import '../../../core/storage/key_value_store.dart';
import 'win.dart';

class WinRepository {
  WinRepository(this._store);

  static const key = 'wins.items';

  final KeyValueStore _store;

  Future<List<Win>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(Win.decode).whereType<Win>().toList();
  }

  Future<void> save(List<Win> wins) =>
      _store.writeList(key, [for (final w in wins) w.encode()]);
}
