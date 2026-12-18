import 'package:flutter/services.dart';

/// Where the lines for the Android home-screen widget are sent.
abstract interface class HomeWidgetSink {
  Future<void> update(List<String> lines);
}

class ChannelHomeWidgetSink implements HomeWidgetSink {
  static const _channel = MethodChannel('solnest/widget');

  @override
  Future<void> update(List<String> lines) async {
    try {
      await _channel.invokeMethod<void>('update', lines);
    } on PlatformException {
      return;
    } on MissingPluginException {
      return;
    }
  }
}
