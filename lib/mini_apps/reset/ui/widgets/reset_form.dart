import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/reset_controller.dart';
import 'feeling_button.dart';

class ResetForm extends StatelessWidget {
  const ResetForm({
    super.key,
    required this.controller,
    required this.noteController,
    required this.onSubmit,
  });

  final ResetController controller;
  final TextEditingController noteController;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How are you feeling?', style: text.titleMedium),
        const SizedBox(height: Spacing.md),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: ResetController.feelings.map((feeling) {
            return FeelingButton(
              label: feeling,
              selected: controller.selectedFeeling == feeling,
              onTap: () => controller.selectFeeling(feeling),
            );
          }).toList(),
        ),
        if (controller.selectedFeeling.isNotEmpty) ...[
          const SizedBox(height: Spacing.lg),
          TextField(
            controller: noteController,
            maxLength: 300,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'What\'s going on? (optional)',
            ),
            onChanged: controller.setNote,
          ),
          const SizedBox(height: Spacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onSubmit,
              icon: const Icon(Icons.favorite_border),
              label: const Text('Let it go'),
              style: FilledButton.styleFrom(
                backgroundColor: SolnestColors.nest,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(Spacing.tap + 8),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
