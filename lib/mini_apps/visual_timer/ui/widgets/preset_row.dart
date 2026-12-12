import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../logic/timer_controller.dart';

class PresetRow extends StatelessWidget {
  const PresetRow({super.key, required this.controller});

  final TimerController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final minutes in TimerController.presets) ...[
          Expanded(child: _Preset(minutes: minutes, controller: controller)),
          if (minutes != TimerController.presets.last) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _Preset extends StatelessWidget {
  const _Preset({required this.minutes, required this.controller});

  final int minutes;
  final TimerController controller;

  @override
  Widget build(BuildContext context) {
    final selected = controller.minutes == minutes;
    return Semantics(
      selected: selected,
      button: true,
      child: SizedBox(
        height: 48,
        child: OutlinedButton(
          onPressed: () => controller.select(minutes),
          style: OutlinedButton.styleFrom(
            backgroundColor: selected ? SolnestColors.nightText : Colors.transparent,
            foregroundColor: selected ? SolnestColors.ink : SolnestColors.nightText,
            side: const BorderSide(color: Color(0xFF6F7DB5), width: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Text('$minutes min'),
        ),
      ),
    );
  }
}
