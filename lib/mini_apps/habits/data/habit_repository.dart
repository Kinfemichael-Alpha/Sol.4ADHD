import '../../../core/storage/key_value_store.dart';
import 'habit.dart';
import 'habit_log_entry.dart';

class HabitRepository {
  HabitRepository(this._store);

  static const itemsKey = 'habits.items';
  static const logKey = 'habits.log';

  final KeyValueStore _store;

  Future<List<Habit>> loadItems() async {
    await _store.refresh();
    final raw = await _store.readList(itemsKey);
    return raw.map(Habit.decode).whereType<Habit>().toList();
  }

  Future<void> saveItems(List<Habit> items) =>
      _store.writeList(itemsKey, [for (final h in items) h.encode()]);

  Future<List<HabitLogEntry>> loadLog() async {
    await _store.refresh();
    final raw = await _store.readList(logKey);
    return raw.map(HabitLogEntry.decode).whereType<HabitLogEntry>().toList();
  }

  Future<void> saveLog(List<HabitLogEntry> entries) =>
      _store.writeList(logKey, [for (final e in entries) e.encode()]);
}