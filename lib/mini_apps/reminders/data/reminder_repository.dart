import '../../../core/storage/key_value_store.dart';
import 'reminder.dart';

class ReminderRepository {
  ReminderRepository(this._store);

  static const key = 'reminders.items';

  final KeyValueStore _store;

  Future<List<Reminder>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return [
      for (final item in raw)
        if (Reminder.decode(item) != null) Reminder.decode(item)!,
    ];
  }

  Future<void> save(List<Reminder> reminders) =>
      _store.writeList(key, [for (final r in reminders) r.encode()]);
}
