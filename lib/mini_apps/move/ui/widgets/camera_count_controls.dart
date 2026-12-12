import 'package:material_ui/material_ui.dart';

class CameraCountControls extends StatelessWidget {
  const CameraCountControls({
    super.key,
    required this.running,
    required this.starting,
    required this.permissionDenied,
    required this.trackingFailed,
    required this.poseNotDetected,
    required this.onStart,
    required this.onStop,
    required this.onUseManual,
  });

  final bool running;
  final bool starting;
  final bool permissionDenied;
  final bool trackingFailed;
  final bool poseNotDetected;
  final VoidCallback onStart;
  final VoidCallback onStop;
  final VoidCallback onUseManual;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (permissionDenied)
          const Text('Camera access is off. Continue with the manual counter.'),
        if (trackingFailed)
          const Text('Tracking stopped. Continue with the manual counter.'),
        if (poseNotDetected)
          const Text('No pose detected. Continue with the manual counter.'),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: running || starting ? null : onStart,
          child: const Text('Start'),
        ),
        OutlinedButton(
          onPressed: running ? onStop : null,
          child: const Text('Stop'),
        ),
        TextButton(
          onPressed: onUseManual,
          child: const Text('Use manual counter'),
        ),
      ],
    );
  }
}
