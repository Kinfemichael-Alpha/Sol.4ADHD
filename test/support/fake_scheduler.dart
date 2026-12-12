import 'package:solnest/mini_apps/reminders/data/reminder.dart';
import 'package:solnest/mini_apps/reminders/data/reminder_scheduler.dart';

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
