import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/logic/pose_geometry.dart';
import 'package:solnest/mini_apps/move/logic/pose_rep_counter.dart';

PosePoint point(double x, double y, [double likelihood = 0.9]) =>
    PosePoint(x, y, likelihood);

/// Arm with a 100 unit upper arm and forearm and the given elbow angle.
PoseArm armWithAngle(double degrees, {double likelihood = 0.9}) {
  final radians = degrees * math.pi / 180;
  return (
    point(0, 0, likelihood),
    point(100, 0, likelihood),
    point(100 + 100 * math.cos(math.pi - radians),
        100 * math.sin(math.pi - radians), likelihood),
  );
}

void main() {
  test('elbow angle is measured correctly', () {
    final (s, e, w) = armWithAngle(90);
    expect(elbowAngleDegrees(s, e, w), closeTo(90, 0.001));
    final (s2, e2, w2) = armWithAngle(170);
    expect(elbowAngleDegrees(s2, e2, w2), closeTo(170, 0.001));
  });

  test('straight arm is up, bent arm is down', () {
    expect(frameFromArm(armWithAngle(170)).torsoRatio, 1.0);
    expect(frameFromArm(armWithAngle(60)).torsoRatio, 0.0);
    expect(frameFromArm(armWithAngle(115)).torsoRatio, closeTo(0.5, 0.001));
  });

  test('confidence is the weakest of the three points', () {
    final (s, e, _) = armWithAngle(120);
    final arm = (s, e, point(100, 100, 0.3));
    expect(frameFromArm(arm).confidence, 0.3);
  });

  test('the arm the camera sees best is used', () {
    final weak = armWithAngle(60, likelihood: 0.2);
    final strong = armWithAngle(170, likelihood: 0.95);
    expect(frameFromBestArm([weak, strong])!.torsoRatio, 1.0);
    expect(frameFromBestArm(const []), isNull);
  });

  test('a bend and stretch sequence is counted as repetitions', () {
    final counter = PoseRepCounter();
    for (var rep = 0; rep < 3; rep++) {
      for (var i = 0; i < 4; i++) {
        counter.addFrame(frameFromArm(armWithAngle(165)));
      }
      for (var i = 0; i < 4; i++) {
        counter.addFrame(frameFromArm(armWithAngle(80)));
      }
    }
    for (var i = 0; i < 4; i++) {
      counter.addFrame(frameFromArm(armWithAngle(165)));
    }
    expect(counter.count, 3);
  });
}
