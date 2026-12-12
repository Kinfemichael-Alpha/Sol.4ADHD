import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../logic/notification_response.dart';
import '../logic/reminder_actions.dart';
import 'reminder.dart';
import 'reminder_scheduler.dart';

class LocalNotificationScheduler implements ReminderScheduler {
  LocalNotificationScheduler({this.onResponse = handleNotificationResponse});

  final void Function(NotificationResponse) onResponse;
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  Future<void> _init() async {
    if (_ready) return;
    tz_data.initializeTimeZones();
    await _setLocalZone();
    await _plugin.initialize(
      const InitializationSettings(android: AndroidInitializationSettings('@mipmap/ic_launcher')),
      onDidReceiveNotificationResponse: onResponse,
      onDidReceiveBackgroundNotificationResponse: backgroundNotificationResponse,
    );
    _ready = true;
  }

  Future<void> _setLocalZone() async {
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } on Object catch (_) {
      tz.setLocalLocation(tz.UTC);
    }
  }

  NotificationDetails _details(int level) => NotificationDetails(
        android: AndroidNotificationDetails(
          'reminders_$level',
          level == 0 ? 'Reminders' : 'Follow-up nudges',
          channelDescription: 'Reminders that follow up until you answer',
          importance: level == 0 ? Importance.high : Importance.max,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
          actions: const [
            AndroidNotificationAction(actionDone, 'Done'),
            AndroidNotificationAction(actionSnooze, 'Snooze 10 min'),
            AndroidNotificationAction(actionTomorrow, 'Tomorrow'),
          ],
        ),
      );

  int _key(int id, int level) => id * 10 + level;

  @override
  Future<void> schedule(Reminder reminder, List<Ping> pings) async {
    await _init();
    for (final ping in pings) {
      await _plugin.zonedSchedule(
        _key(reminder.id, ping.level),
        ping.title,
        ping.body,
        tz.TZDateTime.from(ping.at, tz.local),
        _details(ping.level),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: '${reminder.id}',
      );
    }
  }

  @override
  Future<void> cancel(int reminderId) async {
    await _init();
    for (var level = 0; level < 3; level++) {
      await _plugin.cancel(_key(reminderId, level));
    }
  }

  @override
  Future<bool> permissionsGranted() async {
    await _init();
    return await _android?.areNotificationsEnabled() ?? true;
  }

  @override
  Future<bool> requestPermissions() async {
    await _init();
    final notifications = await _android?.requestNotificationsPermission() ?? true;
    await _android?.requestExactAlarmsPermission();
    return notifications;
  }
}
