import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:solnest/mini_apps/reminders/logic/reminder_actions.dart';

import '../../../support/fake_scheduler.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('applyAction snoozes to 10 minutes after now', () async {
    final repository = ReminderRepository(MemoryStore());
    final scheduler = FakeScheduler();
    await repository.save([Reminder(id: 3, text: 'Stretch', due: now)]);
    final updated = await applyAction(
      repository: repository,
      scheduler: scheduler,
      id: 3,
      action: actionSnooze,
      now: now,
    );
    expect(updated.single.due, now.add(const Duration(minutes: 10)));
    expect(updated.single.done, isFalse);
    expect(scheduler.scheduled[3]!.first.at, now.add(const Duration(minutes: 10)));
    expect(scheduler.scheduled[3], hasLength(3));
  });

  test('applyAction tomorrow and done update only that reminder', () async {
    final repository = ReminderRepository(MemoryStore());
    final scheduler = FakeScheduler();
    final later = now.add(const Duration(hours: 3));
    await repository.save([
      Reminder(id: 4, text: 'Plan', due: DateTime(2026, 12, 11, 9, 15)),
      Reminder(id: 5, text: 'Other', due: later),
    ]);
    final tomorrow = await applyAction(
      repository: repository,
      scheduler: scheduler,
      id: 4,
      action: actionTomorrow,
      now: now,
    );
    expect(tomorrow.first.due, DateTime(2026, 12, 12, 9, 15));
    expect(tomorrow.last.due, later);
    final done = await applyAction(
      repository: repository,
      scheduler: scheduler,
      id: 4,
      action: actionDone,
      now: now,
    );
    expect(done.first.done, isTrue);
    expect(scheduler.scheduled.containsKey(4), isFalse);
  });
}
