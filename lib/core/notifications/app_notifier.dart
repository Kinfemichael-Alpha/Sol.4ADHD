import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../settings/app_settings.dart';
import '../storage/key_value_store.dart';
import 'notification_request.dart';

typedef NotificationResponseHandler = void Function(NotificationResponse response);

class AppNotifier {
  AppNotifier({required this.onForeground, required this.onBackground, this.store});
  final NotificationResponseHandler onForeground;
  final NotificationResponseHandler onBackground;
  final KeyValueStore? store;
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
      onDidReceiveNotificationResponse: onForeground,
      onDidReceiveBackgroundNotificationResponse: onBackground,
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

  Future<bool> _flag(String key) async => await store?.readBool(key) ?? false;

  Future<void> schedule(NotificationRequest request) async {
    final current = store;
    if (current != null && !await AppSettings.notificationsAllowed(current)) return;
    final quiet = current == null ? null : await AppSettings.quietHoursFrom(current);
    final at = quiet?.deferIfQuiet(request.at) ?? request.at;
    final soundOff = await _flag(AppSettings.soundOffKey);
    final vibrationOff = await _flag(AppSettings.vibrationOffKey);
    await _init();
    try {
      await _send(request, at, AndroidScheduleMode.exactAllowWhileIdle, soundOff, vibrationOff);
    } on PlatformException {
      await _send(request, at, AndroidScheduleMode.inexactAllowWhileIdle, soundOff, vibrationOff);
    }
  }

  Future<void> _send(
    NotificationRequest request,
    DateTime at,
    AndroidScheduleMode mode,
    bool soundOff,
    bool vibrationOff,
  ) =>
      _plugin.zonedSchedule(
        request.id,
        request.title,
        request.body,
        tz.TZDateTime.from(at, tz.local),
        NotificationDetails(
          android: _details(request, sound: !soundOff, vibration: !vibrationOff),
        ),
        androidScheduleMode: mode,
        payload: request.payload,
      );

  AndroidNotificationDetails _details(
    NotificationRequest r, {
    required bool sound,
    required bool vibration,
  }) =>
      AndroidNotificationDetails(
        '${r.channelId}_${sound ? 1 : 0}${vibration ? 1 : 0}',
        r.channelName,
        channelDescription: r.channelDescription,
        importance: r.important ? Importance.high : Importance.defaultImportance,
        priority: r.important ? Priority.high : Priority.defaultPriority,
        ongoing: r.ongoing,
        autoCancel: true,
        playSound: sound,
        enableVibration: vibration,
        category: AndroidNotificationCategory.reminder,
        actions: [
          for (final b in r.buttons) AndroidNotificationAction(b.id, b.label, showsUserInterface: b.opensApp),
        ],
      );

  Future<void> cancel(int id) async {
    await _init();
    await _plugin.cancel(id);
  }

  Future<bool> permissionsGranted() async {
    await _init();
    final notifications = await _android?.areNotificationsEnabled() ?? true;
    final exact = await _android?.canScheduleExactNotifications() ?? true;
    return notifications && exact;
  }

  Future<bool> requestPermissions() async {
    await _init();
    final notifications = await _android?.requestNotificationsPermission() ?? true;
    await _android?.requestExactAlarmsPermission();
    return notifications;
  }
}
