import 'package:flutter/services.dart';

/// Text another app shared with Solnest through the Android share sheet.
abstract interface class SharedTextSource {
  /// Returns the shared text once, then null until something new is shared.
  Future<String?> take();
}

class ChannelSharedTextSource implements SharedTextSource {
  static const _channel = MethodChannel('solnest/share');

  @override
  Future<String?> take() async {
    try {
      return await _channel.invokeMethod<String>('takeSharedText');
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
