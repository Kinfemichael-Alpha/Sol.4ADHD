import '../data/pose_source.dart';

enum PoseRepState { up, down }

class PoseRepCounter {
  PoseRepCounter({
    this.minimumConfidence = 0.7,
    this.downThreshold = 0.35,
    this.upThreshold = 0.65,
    this.debounceFrames = 3,
  }) : assert(minimumConfidence >= 0 && minimumConfidence <= 1),
       assert(downThreshold < upThreshold),
       assert(debounceFrames > 0);

  final double minimumConfidence;
  final double downThreshold;
  final double upThreshold;
  final int debounceFrames;

  PoseRepState state = PoseRepState.up;
  PoseRepState? _candidate;
  int _candidateFrames = 0;
  int count = 0;

  int addFrame(PoseFrame frame) {
    if (frame.confidence < minimumConfidence ||
        !frame.torsoRatio.isFinite) {
      return count;
    }

    final next = _stateFor(frame.torsoRatio);
    if (next == null) {
      _clearCandidate();
      return count;
    }
    if (next == state) {
      _clearCandidate();
      return count;
    }
    if (_candidate != next) {
      _candidate = next;
      _candidateFrames = 1;
    } else {
      _candidateFrames += 1;
    }
    if (_candidateFrames >= debounceFrames) {
      final previous = state;
      state = next;
      _clearCandidate();
      if (previous == PoseRepState.down && state == PoseRepState.up) {
        count += 1;
      }
    }
    return count;
  }

  PoseRepState? _stateFor(double ratio) {
    if (ratio <= downThreshold) return PoseRepState.down;
    if (ratio >= upThreshold) return PoseRepState.up;
    return null;
  }

  void _clearCandidate() {
    _candidate = null;
    _candidateFrames = 0;
  }
}
