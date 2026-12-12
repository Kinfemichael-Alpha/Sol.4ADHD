import '../../../core/storage/key_value_store.dart';
import 'focus_session.dart';

class FocusSessionRepository {
  FocusSessionRepository(this._store);

  static const key = 'focus_session.history';

  final KeyValueStore _store;

  Future<List<FocusSession>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(FocusSession.decode).whereType<FocusSession>().toList();
  }

  Future<void> save(List<FocusSession> sessions) =>
      _store.writeList(key, [for (final s in sessions) s.encode()]);
}
