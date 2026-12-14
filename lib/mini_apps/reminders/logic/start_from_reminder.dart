import '../../../core/storage/key_value_store.dart';
import '../../../core/storage/store_keys.dart';
import '../data/reminder_repository.dart';

Future<void> queueFirstStep(KeyValueStore store, int reminderId) async {
  final reminders = await ReminderRepository(store).load();
  for (final r in reminders) {
    if (r.id == reminderId) {
      await store.writeString(firstStepPendingKey, r.text);
      return;
    }
  }
}
