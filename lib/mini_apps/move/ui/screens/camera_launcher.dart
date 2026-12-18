import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/camera_pose_source.dart';
import '../../data/device_camera_source.dart';
import '../../data/mlkit_pose_detector.dart';
import 'camera_count_screen.dart';

const cameraUnavailableMessage =
    'Camera counting is not available on this phone. Use the manual counter.';

/// Opens the camera counter and adds the counted reps through [addRep].
Future<void> openCameraCounter(BuildContext context, VoidCallback addRep) async {
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  List<CameraDescription> cameras;
  try {
    cameras = await availableCameras();
  } on CameraException {
    cameras = const [];
  }
  if (cameras.isEmpty) {
    messenger.showSnackBar(const SnackBar(content: Text(cameraUnavailableMessage)));
    return;
  }
  final camera = cameras.firstWhere(
    (c) => c.lensDirection == CameraLensDirection.front,
    orElse: () => cameras.first,
  );
  final reps = await navigator.push<int>(
    MaterialPageRoute<int>(
      builder: (_) => CameraCountScreen(
        source: CameraPoseSource(DeviceCameraSource(camera), MlKitPoseDetector()),
      ),
    ),
  );
  for (var i = 0; i < (reps ?? 0); i++) {
    addRep();
  }
}
