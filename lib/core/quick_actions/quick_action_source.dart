import 'package:flutter/services.dart';

import 'quick_action.dart';

abstract interface class QuickActionSource {
  /// Returns a widget button press once, then null until another press.
  Future<String?> take();
}

class ChannelQuickActionSource implements QuickActionSource {
  static const _channel = MethodChannel('solnest/widget');

  @override
  Future<String?> take() async {
    try {
      final raw = await _channel.invokeMethod<String>('takeQuickAction');
      if (raw == null || !quickActionIds.contains(raw)) return null;
      return raw;
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
