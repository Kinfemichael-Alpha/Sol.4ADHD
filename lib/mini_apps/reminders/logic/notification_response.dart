import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/storage/preferences_store.dart';
import '../data/local_notification_scheduler.dart';
import '../data/reminder_repository.dart';
import 'reminder_actions.dart';

Future<void> handleNotificationResponse(NotificationResponse response) async {
  final action = response.actionId;
  final id = int.tryParse(response.payload ?? '');
  if (action == null || action.isEmpty || id == null) return;
  final store = await PreferencesStore.open();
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
