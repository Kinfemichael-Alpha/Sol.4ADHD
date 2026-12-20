import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class AddDecisionCard extends StatefulWidget {
  const AddDecisionCard({super.key, required this.onAdd});

  final Future<bool> Function({
    required String question,
    required List<String> options,
  }) onAdd;

  @override
  State<AddDecisionCard> createState() => _AddDecisionCardState();
}

class _AddDecisionCardState extends State<AddDecisionCard> {
  final _question = TextEditingController();
  final _options = [for (var i = 0; i < 3; i++) TextEditingController()];

  @override
  void dispose() {
    _question.dispose();
    for (final controller in _options) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await widget.onAdd(
      question: _question.text,
      options: [for (final controller in _options) controller.text],
    );
    if (!ok || !mounted) return;
    setState(() {
      _question.clear();
      for (final controller in _options) {
        controller.clear();
      }
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Add a repeated choice', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: Spacing.sm),
          TextField(
            controller: _question,
            maxLength: 60,
            decoration: const InputDecoration(labelText: 'Question'),
          ),
          const SizedBox(height: Spacing.xs),
          for (var i = 0; i < 3; i++) ...[
            TextField(
              controller: _options[i],
              maxLength: 40,
              decoration: InputDecoration(labelText: 'Option ${i + 1} (optional)'),
            ),
            const SizedBox(height: Spacing.xs),
          ],
          FilledButton.tonal(
            onPressed: _submit,
            child: const Text('Save these three'),
          ),
        ]),
      ),
    );
  }
}
