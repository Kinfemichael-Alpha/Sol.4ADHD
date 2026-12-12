import 'dart:async';

import 'package:solnest/mini_apps/move/data/pose_source.dart';

class FakePoseSource implements PoseSource {
  final StreamController<PoseFrame> _controller =
      StreamController<PoseFrame>.broadcast();

  @override
  Stream<PoseFrame> get frames => _controller.stream;

  @override
  Future<void> start() async {}

  @override
  Future<void> stop() async {}

  void emit(PoseFrame frame) => _controller.add(frame);

  @override
  Future<void> dispose() => _controller.close();
}
