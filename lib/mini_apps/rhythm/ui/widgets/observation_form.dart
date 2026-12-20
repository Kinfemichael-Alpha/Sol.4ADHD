import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class ObservationForm extends StatefulWidget {
  const ObservationForm({super.key, required this.onAdd});

  final Future<void> Function({
    required String task,
    required int minutes,
    required int hour,
    required int snoozes,
  }) onAdd;

  @override
  State<ObservationForm> createState() => _ObservationFormState();
}

class _ObservationFormState extends State<ObservationForm> {
  final _task = TextEditingController();
  final _minutes = TextEditingController(text: '20');
  final _hour = TextEditingController(text: '${DateTime.now().hour}');
  final _snoozes = TextEditingController(text: '0');

  @override
  void dispose() {
    _task.dispose();
    _minutes.dispose();
    _hour.dispose();
    _snoozes.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    await widget.onAdd(
      task: _task.text,
      minutes: int.tryParse(_minutes.text) ?? 0,
      hour: int.tryParse(_hour.text) ?? -1,
      snoozes: int.tryParse(_snoozes.text) ?? -1,
    );
    if (!mounted) return;
    _task.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(children: [
          TextField(controller: _task, maxLength: 60, decoration: const InputDecoration(labelText: 'Task')),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            Expanded(child: _number(_minutes, 'Minutes')),
            const SizedBox(width: Spacing.sm),
            Expanded(child: _number(_hour, 'Finish hour 0-23')),
            const SizedBox(width: Spacing.sm),
            Expanded(child: _number(_snoozes, 'Snoozes')),
          ]),
          const SizedBox(height: Spacing.sm),
          FilledButton(onPressed: _submit, child: const Text('Log observation')),
        ]),
      ),
    );
  }

  Widget _number(TextEditingController controller, String label) => TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label),
      );
}
