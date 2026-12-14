import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/storage/preferences_store.dart';
import '../data/local_notification_scheduler.dart';
import '../data/reminder_repository.dart';
import 'reminder_actions.dart';
import 'start_from_reminder.dart';

Future<void> handleNotificationResponse(NotificationResponse response) async {
  final action = response.actionId;
  final id = int.tryParse(response.payload ?? '');
  if (id == null) return;
  final store = await PreferencesStore.open();
  if (action == null || action.isEmpty) {
    await queueFirstStep(store, id);
    return;
  }
  await applyAction(
    repository: ReminderRepository(store),
    scheduler: LocalNotificationScheduler(store: store),
    id: id,
    action: action,
    now: DateTime.now(),
  );
}

@pragma('vm:entry-point')
void backgroundNotificationResponse(NotificationResponse response) {
  handleNotificationResponse(response);
}
