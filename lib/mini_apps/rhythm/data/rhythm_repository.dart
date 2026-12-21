import '../../../core/storage/key_value_store.dart';
import 'observation.dart';

class RhythmRepository {
  RhythmRepository(this._store);

  static const key = 'rhythm.observations';

  final KeyValueStore _store;

  Future<List<Observation>> load() async {
    await _store.refresh();
    return (await _store.readList(key))
        .map(Observation.decode)
        .whereType<Observation>()
        .toList();
  }

  Future<void> save(List<Observation> items) => _store.writeList(
        key,
        [for (final item in items) item.encode()],
      );
}
