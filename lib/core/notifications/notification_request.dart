import 'notification_button.dart';

class NotificationRequest {
  const NotificationRequest({
    required this.id,
    required this.title,
    required this.body,
    required this.at,
    required this.channelId,
    required this.channelName,
    this.channelDescription = '',
    this.important = true,
    this.buttons = const [],
    this.payload,
  });

  final int id;
  final String title;
  final String body;
  final DateTime at;
  final String channelId;
  final String channelName;
  final String channelDescription;
  final bool important;
  final List<NotificationButton> buttons;
  final String? payload;
}
