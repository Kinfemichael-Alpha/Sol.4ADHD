import 'dart:math' as math;

import '../data/pose_source.dart';

/// One body point from a pose detector, in image coordinates.
class PosePoint {
  const PosePoint(this.x, this.y, this.likelihood);

  final double x;
  final double y;
  final double likelihood;
}

typedef PoseArm = (PosePoint shoulder, PosePoint elbow, PosePoint wrist);

const _bentDegrees = 70.0;
const _straightDegrees = 160.0;

/// Angle at the elbow, 0 to 180 degrees. Rotating the image does not change it.
double elbowAngleDegrees(PosePoint shoulder, PosePoint elbow, PosePoint wrist) {
  final a = math.atan2(shoulder.y - elbow.y, shoulder.x - elbow.x);
  final b = math.atan2(wrist.y - elbow.y, wrist.x - elbow.x);
  final degrees = (a - b).abs() * 180 / math.pi;
  return degrees > 180 ? 360 - degrees : degrees;
}

/// Turns one arm into a [PoseFrame]. `torsoRatio` is 0 for a fully bent
/// elbow (bottom of a push-up) and 1 for a straight arm (top).
PoseFrame frameFromArm(PoseArm arm) {
  final (shoulder, elbow, wrist) = arm;
  final angle = elbowAngleDegrees(shoulder, elbow, wrist);
  final ratio = ((angle - _bentDegrees) / (_straightDegrees - _bentDegrees))
      .clamp(0.0, 1.0)
      .toDouble();
  final confidence = math.min(
    shoulder.likelihood,
    math.min(elbow.likelihood, wrist.likelihood),
  );
  return PoseFrame(torsoRatio: ratio, confidence: confidence);
}

/// Uses the arm the camera sees best, which is the one facing the phone.
PoseFrame? frameFromBestArm(List<PoseArm> arms) {
  PoseFrame? best;
  for (final arm in arms) {
    final frame = frameFromArm(arm);
    if (best == null || frame.confidence > best.confidence) best = frame;
  }
  return best;
}
