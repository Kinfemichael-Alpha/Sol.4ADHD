import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/pose_source.dart';
import 'pose_rep_counter.dart';

class CameraCountController extends ChangeNotifier {
  CameraCountController(this.source);

  final PoseSource source;
  final PoseRepCounter counter = PoseRepCounter();
  StreamSubscription<PoseFrame>? _subscription;
  Timer? _poseTimeout;
  bool starting = false;
  bool running = false;
  bool permissionDenied = false;
  bool trackingFailed = false;
  bool poseNotDetected = false;
  bool _poseSeen = false;
  bool _disposed = false;

  Future<void> start() async {
    if (starting || running || _disposed) return;
    starting = true;
    _poseSeen = false;
    notifyListeners();
    _subscription = source.frames.listen(_onFrame, onError: _onError);
    try {
      await source.start();
      if (_disposed) return;
      running = true;
      permissionDenied = false;
      trackingFailed = false;
      if (!_poseSeen) {
        _poseTimeout = Timer(const Duration(seconds: 5), () {
          if (!_disposed && !_poseSeen) {
            poseNotDetected = true;
            notifyListeners();
          }
        });
      }
    } on CameraPermissionException {
      await _cancelFrames();
      permissionDenied = true;
    } catch (_) {
      await _cancelFrames();
      rethrow;
    } finally {
      starting = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> stop() async {
    _poseTimeout?.cancel();
    await _cancelFrames();
    await source.stop();
    running = false;
    poseNotDetected = false;
    notifyListeners();
  }

  void _onFrame(PoseFrame frame) {
    counter.addFrame(frame);
    if (frame.confidence >= counter.minimumConfidence &&
        frame.torsoRatio.isFinite) {
      _poseSeen = true;
      _poseTimeout?.cancel();
      poseNotDetected = false;
    }
    notifyListeners();
  }

  void _onError(Object _) {
    _poseTimeout?.cancel();
    unawaited(source.stop());
    running = false;
    trackingFailed = true;
    notifyListeners();
  }

  Future<void> _cancelFrames() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _poseTimeout?.cancel();
    unawaited(_cancelFrames());
    unawaited(source.dispose());
    super.dispose();
  }
}
