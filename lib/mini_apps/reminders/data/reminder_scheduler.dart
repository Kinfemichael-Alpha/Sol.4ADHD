import 'reminder.dart';

class Ping {
  const Ping({required this.level, required this.at, required this.title, required this.body});

  final int level;
  final DateTime at;
  final String title;
  final String body;
}

abstract class ReminderScheduler {
  Future<void> schedule(Reminder reminder, List<Ping> pings);
  Future<void> cancel(int reminderId);
  Future<bool> permissionsGranted();
  Future<bool> requestPermissions();
}
