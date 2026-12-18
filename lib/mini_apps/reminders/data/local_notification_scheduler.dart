import '../../../core/notifications/app_notifier.dart';
import '../../../core/notifications/notification_button.dart';
import '../../../core/notifications/notification_request.dart';
import '../../../core/storage/key_value_store.dart';
import '../logic/escalation_plan.dart';
import '../logic/notification_response.dart';
import '../logic/reminder_actions.dart';
import 'reminder.dart';
import 'reminder_scheduler.dart';

const _reminderButtons = [
  NotificationButton(actionDone, 'Done'),
  NotificationButton(actionSnooze, 'Snooze 10 min'),
  NotificationButton(actionTomorrow, 'Tomorrow'),
];

class LocalNotificationScheduler implements ReminderScheduler {
  LocalNotificationScheduler({KeyValueStore? store, AppNotifier? notifier})
      : _notifier = notifier ??
            AppNotifier(
              onForeground: handleNotificationResponse,
              onBackground: backgroundNotificationResponse,
              store: store,
            );

  final AppNotifier _notifier;

  int _key(int id, int level) => id * 10 + level;

  @override
  Future<void> schedule(Reminder reminder, List<Ping> pings) async {
    for (final ping in pings) {
      await _notifier.schedule(
        NotificationRequest(
          id: _key(reminder.id, ping.level),
          title: ping.title,
          body: ping.body,
          at: ping.at,
          channelId: 'reminders_${ping.level}',
          channelName: ping.level == 0 ? 'Reminders' : 'Follow-up nudges',
          channelDescription: 'Reminders that follow up until you answer',
          important: ping.level == 0,
          ongoing: ping.level == nudgeGaps.length - 1,
          buttons: _reminderButtons,
          payload: '${reminder.id}',
        ),
      );
    }
  }

  @override
  Future<void> cancel(int reminderId) async {
    for (var level = 0; level < 3; level++) {
      await _notifier.cancel(_key(reminderId, level));
    }
  }

  @override
  Future<bool> permissionsGranted() => _notifier.permissionsGranted();

  @override
  Future<bool> requestPermissions() => _notifier.requestPermissions();
}
