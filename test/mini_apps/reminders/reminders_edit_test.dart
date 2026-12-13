import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:solnest/mini_apps/reminders/logic/reminders_controller.dart';

import '../../support/fake_scheduler.dart';

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  RemindersController build(FakeScheduler scheduler) => RemindersController(
        ReminderRepository(MemoryStore()),
        scheduler,
        clock: () => now,
      );

  test('edit changes text and time and reschedules pings', () async {
    final scheduler = FakeScheduler();
    final controller = build(scheduler);
    await controller.load();
    await controller.add('Call', now.add(const Duration(hours: 1)));
    final id = controller.upcoming.first.id;

    final newDue = now.add(const Duration(hours: 3));
    await controller.edit(id, text: ' Call mum ', due: newDue);

    expect(controller.upcoming.first.text, 'Call mum');
    expect(controller.upcoming.first.due, newDue);
    expect(scheduler.scheduled[id]!.first.at, newDue);
  });

  test('edit rejects empty text', () async {
    final controller = build(FakeScheduler());
    await controller.load();
    await controller.add('Keep', now.add(const Duration(hours: 1)));
    final id = controller.upcoming.first.id;

    await controller.edit(id, text: '   ', due: now);

    expect(controller.upcoming.first.text, 'Keep');
  });

  test('new ids never reuse an id still in the list after a delete', () async {
    final controller = build(FakeScheduler());
    await controller.load();
    await controller.add('one', now.add(const Duration(hours: 1)));
    await controller.add('two', now.add(const Duration(hours: 2)));
    final firstId = controller.upcoming.first.id;
    await controller.remove(firstId);
    await controller.add('three', now.add(const Duration(hours: 3)));

    final ids = controller.upcoming.map((r) => r.id).toList();
    expect(ids.toSet().length, ids.length);
  });
}
