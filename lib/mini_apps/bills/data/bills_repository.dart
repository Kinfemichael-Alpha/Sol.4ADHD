import '../../../core/storage/key_value_store.dart';
import 'bill.dart';

class BillsRepository {
  BillsRepository(this._store);

  static const key = 'bills.items';

  final KeyValueStore _store;

  Future<List<Bill>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(Bill.decode).whereType<Bill>().toList();
  }

  Future<void> save(List<Bill> items) =>
      _store.writeList(key, [for (final b in items) b.encode()]);
}
