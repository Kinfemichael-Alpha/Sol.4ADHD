import 'package:flutter_local_notifications/flutter_local_notifications.dart';

bool _consumed = false;

/// The notification button that started the app, once per app start.
Future<NotificationResponse?> takeLaunchResponse() async {
  if (_consumed) return null;
  _consumed = true;
  try {
    final details = await FlutterLocalNotificationsPlugin().getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    return details.notificationResponse;
  } catch (_) {
    return null;
  }
}
