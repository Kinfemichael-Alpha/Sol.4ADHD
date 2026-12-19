import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/move_focus_timer.dart';

class MoveFocusSetupView extends StatefulWidget {
  const MoveFocusSetupView({
    super.key,
    required this.timer,
    required this.onStart,
    required this.onBack,
  });

  final MoveFocusTimer timer;
  final Future<void> Function(String task) onStart;
  final VoidCallback onBack;

  @override
  State<MoveFocusSetupView> createState() => _MoveFocusSetupViewState();
}

class _MoveFocusSetupViewState extends State<MoveFocusSetupView> {
  final _task = TextEditingController();
  final _customMinutes = TextEditingController();
  bool _customSelected = false;
  bool _customValid = false;

  void _selectCustom(String value) {
    _customSelected = true;
    final minutes = int.tryParse(value);
    _customValid = minutes != null && widget.timer.selectMinutes(minutes);
    setState(() {});
  }

  void _activateCustom() => _selectCustom(_customMinutes.text);

  @override
  void dispose() {
    _task.dispose();
    _customMinutes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timer = widget.timer;
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        TextField(
          controller: _task,
          maxLength: 100,
          decoration: const InputDecoration(
            labelText: 'What would you like to focus on? (optional)',
            counterText: '',
          ),
        ),
        const SizedBox(height: Spacing.lg),
        const Text('Choose a length'),
        Wrap(
          spacing: Spacing.sm,
          children: [15, 25, 45, 60]
              .map(
                (minutes) => ChoiceChip(
                  label: Text('$minutes min'),
                  selected: !_customSelected && timer.minutes == minutes,
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  onSelected: (_) {
                    timer.selectMinutes(minutes);
                    setState(() => _customSelected = false);
                  },
                ),
              )
              .toList(),
        ),
        TextField(
          controller: _customMinutes,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Custom minutes (1-120)'),
          onTap: _activateCustom,
          onChanged: _selectCustom,
        ),
        const SizedBox(height: Spacing.lg),
        FilledButton(
          onPressed: !_customSelected || _customValid
              ? () => widget.onStart(_task.text)
              : null,
          child: const Text('Start focus'),
        ),
        TextButton(
          onPressed: widget.onBack,
          child: const Text('Back to Move'),
        ),
      ],
    );
  }
}
