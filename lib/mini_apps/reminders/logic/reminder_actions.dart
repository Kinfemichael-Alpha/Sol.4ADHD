import '../data/reminder.dart';
import '../data/reminder_repository.dart';
import '../data/reminder_scheduler.dart';
import 'escalation_plan.dart';
import 'reminder_tone.dart';

const actionDone = 'done';
const actionSnooze = 'snooze';
const actionTomorrow = 'tomorrow';

Future<List<Reminder>> applyAction({
  required ReminderRepository repository,
  required ReminderScheduler scheduler,
  required int id,
  required String action,
  required DateTime now,
  ReminderTone tone = ReminderTone.gentle,
}) async {
  final all = await repository.load();
  final updated = <Reminder>[];
  for (final reminder in all) {
    if (reminder.id != id) {
      updated.add(reminder);
      continue;
    }
    await scheduler.cancel(id);
    final next = _next(reminder, action, now);
    if (next != null) {
      updated.add(next);
      if (!next.done) await scheduler.schedule(next, buildPings(next, now, tone: tone));
    }
  }
  await repository.save(updated);
  return updated;
}

Reminder? _next(Reminder reminder, String action, DateTime now) {
  switch (action) {
    case actionDone:
      return reminder.copyWith(done: true);
    case actionSnooze:
      return reminder.copyWith(due: now.add(const Duration(minutes: 10)));
    case actionTomorrow:
      return reminder.copyWith(
        due: DateTime(now.year, now.month, now.day + 1, reminder.due.hour, reminder.due.minute),
      );
    default:
      return reminder;
  }
}
