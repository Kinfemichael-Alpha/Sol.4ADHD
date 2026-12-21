import 'package:flutter/services.dart';

import 'ambient_sound.dart';

class ChannelAmbientSound implements AmbientSound {
  static const _channel = MethodChannel('solnest/ambient');

  @override
  Future<bool> start() async {
    try {
      return await _channel.invokeMethod<bool>('start') ?? false;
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
