import '../../../core/storage/key_value_store.dart';
import '../logic/reminder_tone.dart';
import 'reminder.dart';

class ReminderRepository {
  ReminderRepository(this._store);

  static const key = 'reminders.items';

  final KeyValueStore _store;

  Future<List<Reminder>> load() async {
    await _store.refresh();
    final raw = await _store.readList(key);
    return raw.map(Reminder.decode).whereType<Reminder>().toList();
  }

  static const toneKey = 'reminders.tone';

  Future<ReminderTone> loadTone() async =>
      toneFromName(await _store.readString(toneKey));

  Future<void> saveTone(ReminderTone tone) => _store.writeString(toneKey, tone.name);

  Future<void> save(List<Reminder> reminders) =>
      _store.writeList(key, [for (final r in reminders) r.encode()]);
}
