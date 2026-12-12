import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/mini_apps/move/data/pose_source.dart';
import 'package:solnest/mini_apps/move/logic/pose_rep_counter.dart';

void main() {
  PoseFrame pose(double ratio, {double confidence = 0.95}) =>
      PoseFrame(torsoRatio: ratio, confidence: confidence);

  test('counts only a debounced descent followed by ascent', () {
    final counter = PoseRepCounter(debounceFrames: 2);
    counter.addFrame(pose(0.2));
    counter.addFrame(pose(0.2));
    counter.addFrame(pose(0.8));
    expect(counter.count, 0);
    counter.addFrame(pose(0.8));
    expect(counter.count, 1);
  });

  test('ignores frames below minimum confidence', () {
    final counter = PoseRepCounter(debounceFrames: 2);
    for (var i = 0; i < 5; i++) {
      counter.addFrame(pose(0.2, confidence: 0.2));
      counter.addFrame(pose(0.8, confidence: 0.2));
    }
    expect(counter.count, 0);
    expect(counter.state, PoseRepState.up);
  });

  test('pause at the top does not double count a repetition', () {
    final counter = PoseRepCounter(debounceFrames: 2);
    for (var i = 0; i < 2; i++) {
      counter.addFrame(pose(0.2));
    }
    for (var i = 0; i < 2; i++) {
      counter.addFrame(pose(0.8));
    }
    for (var i = 0; i < 8; i++) {
      counter.addFrame(pose(0.8));
    }
    expect(counter.count, 1);
  });
}
