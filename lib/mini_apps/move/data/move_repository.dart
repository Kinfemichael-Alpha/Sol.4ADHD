import '../../../core/storage/key_value_store.dart';

class MoveRepository {
  MoveRepository(this._store);

  static const key = 'move.history';

  final KeyValueStore _store;

  Future<List<int>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(int.tryParse).whereType<int>().toList();
  }

  Future<List<int>> loadHistory() => load();

  Future<void> save(int count) async {
    final history = await load();
    await _store.writeList(
      key,
      [...history, count].map((value) => '$value').toList(),
    );
  }

  Future<void> addHistory(int count) => save(count);

  Future<void> saveCount(int count) => save(count);
}
