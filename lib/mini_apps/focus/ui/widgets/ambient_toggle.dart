import 'package:material_ui/material_ui.dart';

import '../../../../core/ambient/ambient_sound.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class AmbientToggle extends StatefulWidget {
  const AmbientToggle({super.key, required this.sound});

  final AmbientSound sound;

  @override
  State<AmbientToggle> createState() => _AmbientToggleState();
}

class _AmbientToggleState extends State<AmbientToggle> {
  bool _on = false;

  Future<void> _change(bool value) async {
    if (!value) {
      await widget.sound.stop();
      if (mounted) setState(() => _on = false);
      return;
    }
    final ok = await widget.sound.start();
    if (!ok || !mounted) return;
    setState(() => _on = true);
  }

  @override
  void dispose() {
    widget.sound.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: SwitchListTile(
        value: _on,
        onChanged: _change,
        title: const Text('Ambient sound'),
        subtitle: const Text('Offline, bundled with the app. Off by default.'),
      ),
    );
  }
}
