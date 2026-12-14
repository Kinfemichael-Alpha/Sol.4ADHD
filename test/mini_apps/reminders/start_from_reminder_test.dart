import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/core/storage/store_keys.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:solnest/mini_apps/reminders/logic/start_from_reminder.dart';

void main() {
  test('tapping a reminder queues its text as the first step task', () async {
    final store = MemoryStore();
    final repo = ReminderRepository(store);
    await repo.save([Reminder(id: 7, text: 'Email the landlord', due: DateTime(2026, 12, 14, 9))]);

    await queueFirstStep(store, 7);

    expect(await store.readString(firstStepPendingKey), 'Email the landlord');
  });

  test('unknown reminder queues nothing', () async {
    final store = MemoryStore();
    await queueFirstStep(store, 99);
    expect(await store.readString(firstStepPendingKey), isNull);
  });
}
