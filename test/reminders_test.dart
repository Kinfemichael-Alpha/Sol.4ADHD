import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_repository.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_scheduler.dart';
import 'package:solnest/mini_apps/reminders/logic/escalation_plan.dart';
import 'package:solnest/mini_apps/reminders/logic/quick_times.dart';
import 'package:solnest/mini_apps/reminders/logic/reminder_actions.dart';
import 'package:solnest/mini_apps/reminders/logic/reminders_controller.dart';

class FakeScheduler implements ReminderScheduler {
  final Map<int, List<Ping>> scheduled = {};

  @override
  Future<void> schedule(Reminder reminder, List<Ping> pings) async =>
      scheduled[reminder.id] = pings;

  @override
  Future<void> cancel(int reminderId) async => scheduled.remove(reminderId);

  @override
  Future<bool> permissionsGranted() async => true;

  @override
  Future<bool> requestPermissions() async => true;
}

void main() {
  final now = DateTime(2026, 12, 11, 10, 0);

  test('escalation has three pings and skips the past', () {
    final r = Reminder(id: 1, text: 'Call', due: now.add(const Duration(minutes: 1)));
    expect(buildPings(r, now).map((p) => p.level), [0, 1, 2]);
    final late = Reminder(id: 1, text: 'Call', due: now.subtract(const Duration(minutes: 6)));
    expect(buildPings(late, now).map((p) => p.level), [2]);
  });

  test('quick times resolve in the future', () {
    for (final q in quickTimes) {
      expect(q.resolve(now).isAfter(now), isTrue, reason: q.label);
    }
    expect(quickTimes[2].resolve(DateTime(2026, 12, 11, 19)).day, 12);
  });

  test('controller adds, snoozes, postpones and completes', () async {
    final store = MemoryStore();
    final scheduler = FakeScheduler();
    var clock = now;
    final controller = RemindersController(
      ReminderRepository(store),
      scheduler,
      clock: () => clock,
    );
    await controller.load();
    await controller.add('Pay bill', now.add(const Duration(hours: 1)));
    final id = controller.upcoming.single.id;
    expect(scheduler.scheduled[id], hasLength(3));

    await controller.act(id, actionSnooze);
    expect(controller.upcoming.single.due, now.add(const Duration(minutes: 10)));

    await controller.act(id, actionTomorrow);
    expect(controller.upcoming.single.due.day, 12);

    await controller.act(id, actionDone);
    expect(controller.upcoming, isEmpty);
    expect(scheduler.scheduled.containsKey(id), isFalse);
    clock = now;
  });

  test('empty text is ignored and state persists', () async {
    final store = MemoryStore();
    final controller = RemindersController(
      ReminderRepository(store),
      FakeScheduler(),
      clock: () => now,
    );
    await controller.add('  ', now);
    expect(controller.upcoming, isEmpty);
    await controller.add('Keep', now.add(const Duration(hours: 2)));
    final again = RemindersController(ReminderRepository(store), FakeScheduler(), clock: () => now);
    await again.load();
    expect(again.upcoming.single.text, 'Keep');
  });
}
