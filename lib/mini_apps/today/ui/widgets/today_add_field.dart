import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class TodayAddField extends StatelessWidget {
  const TodayAddField({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  final TextEditingController controller;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: TextField(
          controller: controller,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'One important thing...',
          ),
          onSubmitted: (_) => onAdd(),
        ),
      ),
      const SizedBox(width: Spacing.sm),
      FilledButton(
        onPressed: onAdd,
        style: FilledButton.styleFrom(
          backgroundColor: SolnestColors.sun,
          foregroundColor: SolnestColors.ink,
        ),
        child: const Text('Add'),
      ),
    ]);
  }
}
