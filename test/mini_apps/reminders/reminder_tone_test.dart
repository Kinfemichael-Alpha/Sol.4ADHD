import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:solnest/mini_apps/reminders/logic/escalation_plan.dart';
import 'package:solnest/mini_apps/reminders/logic/reminder_tone.dart';
import 'package:solnest/mini_apps/reminders/logic/reminders_controller.dart';

import '../../support/fake_scheduler.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);
  final due = now.add(const Duration(hours: 1));

  test('each tone gives its own first title', () {
    final r = Reminder(id: 1, text: 'Call', due: due);
    final titles = {
      for (final t in ReminderTone.values) t: buildPings(r, now, tone: t).first.title,
    };
    expect(titles.values.toSet().length, 3);
    expect(titles[ReminderTone.firm], 'Time for this');
  });

  test('unknown tone name falls back to gentle', () {
    expect(toneFromName('nope'), ReminderTone.gentle);
    expect(toneFromName('firm'), ReminderTone.firm);
  });

  test('tone is saved and reloaded', () async {
    final store = MemoryStore();
    final repo = ReminderRepository(store);
    await repo.saveTone(ReminderTone.playful);
    expect(await repo.loadTone(), ReminderTone.playful);
  });

  test('setTone reschedules upcoming reminders with the new titles', () async {
    final scheduler = FakeScheduler();
    final controller = RemindersController(
      ReminderRepository(MemoryStore()),
      scheduler,
      clock: () => now,
    );
    await controller.load();
    await controller.add('Water', due);
    final id = controller.upcoming.first.id;

    await controller.setTone(ReminderTone.firm);

    expect(controller.tone, ReminderTone.firm);
    expect(scheduler.scheduled[id]!.first.title, 'Time for this');
  });
}
