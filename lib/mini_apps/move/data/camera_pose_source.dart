import 'dart:async';

import 'package:flutter/widgets.dart';

import 'pose_source.dart';

abstract interface class CameraFrameSource {
  Stream<Object> get frames;
  Widget get preview;
  Future<void> start();
  Future<void> stop();
}

abstract interface class OnDevicePoseDetector {
  Future<PoseFrame?> detect(Object cameraFrame);
  Future<void> close();
}

class CameraPoseSource implements PoseSource {
  CameraPoseSource(this.camera, this.detector);

  final CameraFrameSource camera;
  final OnDevicePoseDetector detector;
  final StreamController<PoseFrame> _frames =
      StreamController<PoseFrame>.broadcast();
  StreamSubscription<Object>? _subscription;
  bool _starting = false;

  Widget get preview => camera.preview;

  @override
  Stream<PoseFrame> get frames => _frames.stream;

  @override
  Future<void> start() async {
    if (_subscription != null || _starting) return;
    _starting = true;
    try {
      await camera.start();
      _subscription = camera.frames
          .asyncMap(detector.detect)
          .where((pose) => pose != null)
          .cast<PoseFrame>()
          .listen(_frames.add, onError: _frames.addError);
    } finally {
      _starting = false;
    }
  }

  @override
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
    await camera.stop();
  }

  @override
  Future<void> dispose() async {
    await stop();
    await detector.close();
    await _frames.close();
  }
}
