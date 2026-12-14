import '../../../core/storage/key_value_store.dart';
import 'move_session.dart' as history;

class MoveRepository {
  MoveRepository(this._store, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const key = 'move.history';

  final KeyValueStore _store;
  final DateTime Function() _clock;

  Future<List<int>> load() async {
    final sessions = await loadSessions();
    return sessions.map((session) => session.count).toList();
  }

  Future<List<history.MoveSession>> loadSessions() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw
        .map(history.MoveSession.decode)
        .whereType<history.MoveSession>()
        .toList();
  }

  Future<List<int>> loadHistory() => load();

  Future<void> save(int count) => saveSession(
    history.MoveSession(count: count, day: _clock()),
  );

  Future<void> saveSession(history.MoveSession session) async {
    await _store.refresh();
    final entries = await _store.readList(key);
    await _store.writeList(key, [...entries, session.encode()]);
  }

  Future<void> addHistory(int count) => save(count);

  Future<void> saveCount(int count) => save(count);
}
