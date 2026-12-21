import 'package:flutter/services.dart';

import 'photo_path_picker.dart';

class ChannelPhotoPathPicker implements PhotoPathPicker {
  static const _channel = MethodChannel('solnest/photo');

  @override
  Future<String?> pick() async {
    try {
      return await _channel.invokeMethod<String>('capture');
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
