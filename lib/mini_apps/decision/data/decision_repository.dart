import '../../../core/storage/key_value_store.dart';
import 'decision.dart';

class DecisionRepository {
  DecisionRepository(this._store);

  static const key = 'decision.cards';

  final KeyValueStore _store;

  Future<List<Decision>> load() async {
    await _store.refresh();
    return (await _store.readList(key))
        .map(Decision.decode)
        .whereType<Decision>()
        .toList();
  }

  Future<void> save(List<Decision> items) => _store.writeList(
        key,
        [for (final item in items) item.encode()],
      );
}
