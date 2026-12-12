import '../../../core/storage/key_value_store.dart';

class ThoughtRepository {
  ThoughtRepository(this._store);

  static const key = 'brain_dump.thoughts';

  final KeyValueStore _store;

  Future<List<String>> load() => _store.readList(key);

  Future<void> save(List<String> thoughts) => _store.writeList(key, thoughts);
}
