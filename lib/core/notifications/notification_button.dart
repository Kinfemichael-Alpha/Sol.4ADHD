class NotificationButton {
  const NotificationButton(this.id, this.label, {this.opensApp = false});

  final String id;
  final String label;

  /// When true, tapping the button opens the app instead of running silently.
  final bool opensApp;
}
