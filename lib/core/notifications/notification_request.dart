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
    this.ongoing = false,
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

  /// Cannot be swiped away on most Android versions; tapping it or an
  /// action button still removes it.
  final bool ongoing;
  final List<NotificationButton> buttons;
  final String? payload;
}
