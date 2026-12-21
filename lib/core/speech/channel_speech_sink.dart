import 'package:flutter/services.dart';

import 'speech_sink.dart';

class ChannelSpeechSink implements SpeechSink {
  static const _channel = MethodChannel('solnest/speech');

  @override
  Future<bool> speak(String text) async {
    try {
      return await _channel.invokeMethod<bool>('speak', text) ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<void> stop() async {
    try {
      await _channel.invokeMethod<void>('stop');
    } on PlatformException {
      return;
    } on MissingPluginException {
      return;
    }
  }
}
