import '../../../core/storage/key_value_store.dart';
import 'move_bests.dart';
import 'move_plank_timer_snapshot.dart';
import 'move_session.dart' as history;

class MoveRepository {
  MoveRepository(this._store, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const key = 'move.history';
  static const bestsKey = 'move.bests';
  static const _plankStartKey = 'move.plank.started_at';
  static const _plankGoalKey = 'move.plank.goal_minutes';
  static const _plankBackgroundKey = 'move.plank.backgrounded_at';
  final KeyValueStore _store;
  final DateTime Function() _clock;

  DateTime get now => _clock();

  Future<MovePlankTimerSnapshot?> loadPlankTimer() async {
    await _store.refresh();
    final start = DateTime.tryParse(
      await _store.readString(_plankStartKey) ?? '',
    );
    if (start == null) return null;
    final goal = int.tryParse(await _store.readString(_plankGoalKey) ?? '') ?? 10;
    final backgroundedAt = DateTime.tryParse(
      await _store.readString(_plankBackgroundKey) ?? '',
    );
    return MovePlankTimerSnapshot(
      startedAt: start,
      goalMinutes: goal,
      backgroundedAt: backgroundedAt,
    );
  }

  Future<void> savePlankTimer(DateTime startedAt, int goalMinutes) async {
    await _store.writeString(_plankStartKey, startedAt.toIso8601String());
    await _store.writeString(_plankGoalKey, '$goalMinutes');
  }

  Future<void> savePlankBackgroundedAt(DateTime time) =>
      _store.writeString(_plankBackgroundKey, time.toIso8601String());

  Future<void> clearPlankBackgroundedAt() =>
      _store.writeString(_plankBackgroundKey, '');

  Future<void> clearPlankTimer() async {
    await _store.writeString(_plankStartKey, '');
    await _store.writeString(_plankGoalKey, '');
    await _store.writeString(_plankBackgroundKey, '');
  }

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

  Future<MoveBests> loadBests() async {
    await _store.refresh();
    return MoveBests.decode(await _store.readString(bestsKey));
  }

  Future<void> saveBests(MoveBests bests) =>
      _store.writeString(bestsKey, bests.encode());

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
