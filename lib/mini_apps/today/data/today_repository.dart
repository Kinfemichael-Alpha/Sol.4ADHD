import '../../../core/storage/key_value_store.dart';
import 'today_item.dart';

class TodayRepository {
  TodayRepository(this._store);

  static const key = 'today.items';

  final KeyValueStore _store;

  Future<List<TodayItem>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(TodayItem.decode).whereType<TodayItem>().toList();
  }

  Future<void> save(List<TodayItem> items) =>
      _store.writeList(key, [for (final i in items) i.encode()]);
}
