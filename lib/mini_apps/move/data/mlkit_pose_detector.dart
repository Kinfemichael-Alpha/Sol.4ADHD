import 'dart:ui';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_commons/google_mlkit_commons.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

import '../logic/pose_geometry.dart';
import 'camera_pose_source.dart';
import 'camera_shot.dart';
import 'pose_source.dart';

/// On-device pose detection with ML Kit. No network is used.
class MlKitPoseDetector implements OnDevicePoseDetector {
  final PoseDetector _detector = PoseDetector(
    options: PoseDetectorOptions(mode: PoseDetectionMode.stream),
  );

  @override
  Future<PoseFrame?> detect(Object cameraFrame) async {
    if (cameraFrame is! CameraShot) return null;
    final input = _toInputImage(cameraFrame);
    if (input == null) return null;
    final poses = await _detector.processImage(input);
    if (poses.isEmpty) return null;
    final landmarks = poses.first.landmarks;
    return frameFromBestArm([
      for (final side in _sides)
        if (_arm(landmarks, side) case final arm?) arm,
    ]);
  }

  @override
  Future<void> close() => _detector.close();

  static const _sides = [
    (PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist),
    (PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow, PoseLandmarkType.rightWrist),
  ];

  PoseArm? _arm(
    Map<PoseLandmarkType, PoseLandmark> landmarks,
    (PoseLandmarkType, PoseLandmarkType, PoseLandmarkType) side,
  ) {
    final shoulder = landmarks[side.$1];
    final elbow = landmarks[side.$2];
    final wrist = landmarks[side.$3];
    if (shoulder == null || elbow == null || wrist == null) return null;
    PosePoint point(PoseLandmark l) => PosePoint(l.x, l.y, l.likelihood);
    return (point(shoulder), point(elbow), point(wrist));
  }

  InputImage? _toInputImage(CameraShot shot) {
    final image = shot.image;
    if (image.planes.length != 1) return null;
    final rotation = _rotation(shot);
    if (rotation == null) return null;
    final plane = image.planes.first;
    return InputImage.fromBytes(
      bytes: plane.bytes,
      metadata: InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: InputImageFormat.nv21,
        bytesPerRow: plane.bytesPerRow,
      ),
    );
  }

  InputImageRotation? _rotation(CameraShot shot) {
    const device = {
      DeviceOrientation.portraitUp: 0,
      DeviceOrientation.landscapeLeft: 90,
      DeviceOrientation.portraitDown: 180,
      DeviceOrientation.landscapeRight: 270,
    };
    final compensation = device[shot.orientation] ?? 0;
    final sensor = shot.camera.sensorOrientation;
    final degrees = shot.camera.lensDirection == CameraLensDirection.front
        ? (sensor + compensation) % 360
        : (sensor - compensation + 360) % 360;
    return switch (degrees) {
      0 => InputImageRotation.rotation0deg,
      90 => InputImageRotation.rotation90deg,
      180 => InputImageRotation.rotation180deg,
      270 => InputImageRotation.rotation270deg,
      _ => null,
    };
  }
}
