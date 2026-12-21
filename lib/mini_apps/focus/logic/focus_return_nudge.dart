import '../../../core/notifications/app_notifier.dart';
import '../../../core/notifications/notification_request.dart';
import '../../../core/storage/key_value_store.dart';

const focusReturnNudgeId = 91001;
const focusBreakMinutes = 2;

NotificationRequest focusReturnRequest(DateTime now) => NotificationRequest(
      id: focusReturnNudgeId,
      title: 'Return to focus',
      body: 'Your break is over. One small step back.',
      at: now.add(const Duration(minutes: focusBreakMinutes)),
      channelId: 'focus_return',
      channelName: 'Return nudges',
      important: false,
    );

/// One local nudge when the short break is over. No server, no tracking.
Future<void> scheduleReturnNudge(KeyValueStore store, DateTime now) async {
  final notifier = AppNotifier(
    onForeground: (_) {},
    onBackground: (_) {},
    store: store,
  );
  await notifier.schedule(focusReturnRequest(now));
}
