import '../../../core/storage/key_value_store.dart';
import 'move_focus_timer_snapshot.dart';

class MoveFocusRepository {
  MoveFocusRepository(this._store, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const _startKey = 'move.focus.started_at';
  static const _minutesKey = 'move.focus.minutes';
  static const _taskKey = 'move.focus.task';

  final KeyValueStore _store;
  final DateTime Function() _clock;

  DateTime get now => _clock();

  Future<MoveFocusTimerSnapshot?> load() async {
    await _store.refresh();
    final startedAt = DateTime.tryParse(
      await _store.readString(_startKey) ?? '',
    );
    final minutes = int.tryParse(await _store.readString(_minutesKey) ?? '');
    if (startedAt == null || minutes == null || minutes < 1 || minutes > 120) {
      return null;
    }
    return MoveFocusTimerSnapshot(
      startedAt: startedAt,
      minutes: minutes,
      task: await _store.readString(_taskKey) ?? '',
    );
  }

  Future<void> save(DateTime startedAt, int minutes, String task) async {
    await _store.writeString(_startKey, startedAt.toIso8601String());
    await _store.writeString(_minutesKey, '$minutes');
    await _store.writeString(_taskKey, task);
  }

  Future<void> clear() async {
    await _store.writeString(_startKey, '');
    await _store.writeString(_minutesKey, '');
    await _store.writeString(_taskKey, '');
  }
}
