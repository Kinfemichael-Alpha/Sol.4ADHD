import 'dart:async';

class PoseFrame {
  const PoseFrame({
    required this.torsoRatio,
    required this.confidence,
  });

  final double torsoRatio;
  final double confidence;
}

abstract interface class PoseSource {
  Stream<PoseFrame> get frames;
  Future<void> start();
  Future<void> stop();
  Future<void> dispose();
}

class CameraPermissionException implements Exception {
  const CameraPermissionException();
}
