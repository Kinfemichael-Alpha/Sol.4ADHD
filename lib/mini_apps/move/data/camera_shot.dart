import 'package:camera/camera.dart';
import 'package:flutter/services.dart';

/// One camera image in memory, with what a detector needs to read it.
/// It is never written to disk or sent anywhere.
class CameraShot {
  const CameraShot(this.image, this.camera, this.orientation);

  final CameraImage image;
  final CameraDescription camera;
  final DeviceOrientation orientation;
}
