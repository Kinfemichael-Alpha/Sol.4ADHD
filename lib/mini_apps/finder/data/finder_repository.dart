import '../../../core/storage/key_value_store.dart';
import 'action_check.dart';
import 'finder_item.dart';

class FinderRepository {
  FinderRepository(this._store);

  static const itemsKey = 'finder.items';
  static const checksKey = 'finder.checks';

  final KeyValueStore _store;

  Future<List<FinderItem>> loadItems() async {
    await _store.refresh();
    return (await _store.readList(itemsKey))
        .map(FinderItem.decode)
        .whereType<FinderItem>()
        .toList();
  }

  Future<void> saveItems(List<FinderItem> items) =>
      _store.writeList(itemsKey, [for (final item in items) item.encode()]);

  Future<List<ActionCheck>> loadChecks() async {
    await _store.refresh();
    return (await _store.readList(checksKey))
        .map(ActionCheck.decode)
        .whereType<ActionCheck>()
        .toList();
  }

  Future<void> saveChecks(List<ActionCheck> checks) =>
      _store.writeList(checksKey, [for (final check in checks) check.encode()]);
}
