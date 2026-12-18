import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/camera_pose_source.dart';
import '../../logic/camera_count_controller.dart';
import '../widgets/camera_count_controls.dart';

class CameraCountScreen extends StatefulWidget {
  const CameraCountScreen({
    super.key,
    required this.source,
  });

  final CameraPoseSource source;

  @override
  State<CameraCountScreen> createState() => _CameraCountScreenState();
}

class _CameraCountScreenState extends State<CameraCountScreen> {
  late final CameraCountController _controller =
      CameraCountController(widget.source);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.of(context).pop(_controller.counter.count);
      },
      child: Scaffold(
      appBar: AppBar(title: const Text('Camera counter')),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            AspectRatio(aspectRatio: 4 / 3, child: widget.source.preview),
            const SizedBox(height: Spacing.lg),
            Center(
              child: Text('${_controller.counter.count}', style: text.displayLarge),
            ),
            CameraCountControls(
              running: _controller.running,
              starting: _controller.starting,
              permissionDenied: _controller.permissionDenied,
              trackingFailed: _controller.trackingFailed,
              poseNotDetected: _controller.poseNotDetected,
              onStart: _controller.start,
              onStop: _controller.stop,
              onUseManual: () => Navigator.of(context).pop(_controller.counter.count),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
