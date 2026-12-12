import '../../../core/storage/key_value_store.dart';
import 'body_double_session.dart';

class BodyDoubleRepository {
  BodyDoubleRepository(this._store);

  static const key = 'body_double.history';

  final KeyValueStore _store;

  Future<List<BodyDoubleSession>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(BodyDoubleSession.decode).whereType<BodyDoubleSession>().toList();
  }

  Future<void> save(List<BodyDoubleSession> sessions) =>
      _store.writeList(key, [for (final s in sessions) s.encode()]);
}
