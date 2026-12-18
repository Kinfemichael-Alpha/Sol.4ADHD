import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'camera_pose_source.dart';
import 'camera_shot.dart';
import 'pose_source.dart';

/// The phone camera, with a live preview and about 8 frames per second.
class DeviceCameraSource implements CameraFrameSource {
  DeviceCameraSource(this.description);

  static const _minGap = Duration(milliseconds: 120);

  final CameraDescription description;
  final StreamController<Object> _frames = StreamController<Object>.broadcast();
  CameraController? _controller;
  bool _starting = false;
  DateTime _lastFrame = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  Stream<Object> get frames => _frames.stream;

  @override
  Widget get preview {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return const SizedBox.shrink();
    }
    return CameraPreview(controller);
  }

  @override
  Future<void> start() async {
    if (_controller != null || _starting) return;
    _starting = true;
    final controller = CameraController(
      description,
      ResolutionPreset.low,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.nv21,
    );
    try {
      await controller.initialize();
      await controller.startImageStream(_onImage);
      _controller = controller;
    } on CameraException catch (error) {
      await controller.dispose();
      if (error.code.startsWith('CameraAccess')) {
        throw const CameraPermissionException();
      }
      rethrow;
    } finally {
      _starting = false;
    }
  }

  void _onImage(CameraImage image) {
    final now = DateTime.now();
    if (now.difference(_lastFrame) < _minGap || _frames.isClosed) return;
    _lastFrame = now;
    final orientation =
        _controller?.value.deviceOrientation ?? DeviceOrientation.portraitUp;
    _frames.add(CameraShot(image, description, orientation));
  }

  @override
  Future<void> stop() async {
    final controller = _controller;
    _controller = null;
    if (controller == null) return;
    try {
      if (controller.value.isStreamingImages) {
        await controller.stopImageStream();
      }
    } on CameraException {
      // The camera is being closed anyway.
    }
    await controller.dispose();
  }
}
