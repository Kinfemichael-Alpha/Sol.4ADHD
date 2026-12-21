import 'package:flutter/foundation.dart';

/// A reminder action that must be unlocked with a puzzle first.
class PendingAlarm {
  const PendingAlarm(this.id, this.action);

  final int id;
  final String action;
}

/// The notification handler sets this; the app shows the puzzle.
final ValueNotifier<PendingAlarm?> pendingAlarm = ValueNotifier<PendingAlarm?>(null);
