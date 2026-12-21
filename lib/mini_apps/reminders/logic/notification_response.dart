import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/puzzle/alarm_gate.dart';
import '../../../core/puzzle/puzzle_settings.dart';
import '../../../core/storage/preferences_store.dart';
import '../data/local_notification_scheduler.dart';
import '../data/reminder_repository.dart';
import 'reminder_actions.dart';
import 'start_from_reminder.dart';

Future<void> handleNotificationResponse(
  NotificationResponse response, {
  bool allowPuzzle = true,
}) async {
  final action = response.actionId;
  final id = int.tryParse(response.payload ?? '');
  if (id == null) return;
  final store = await PreferencesStore.open();
  if (action == null || action.isEmpty) {
    await queueFirstStep(store, id);
    return;
  }
  final puzzleOn = allowPuzzle && await PuzzleSettings(store).level() > 0;
  if (puzzleOn && _needsPuzzle(action)) {
    pendingAlarm.value = PendingAlarm(id, action);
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
  handleNotificationResponse(response, allowPuzzle: false);
}

bool _needsPuzzle(String action) =>
    action == actionDone || action == actionSnooze || action == actionTomorrow;
