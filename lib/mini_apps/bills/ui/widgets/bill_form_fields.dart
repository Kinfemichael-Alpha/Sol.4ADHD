import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';

class BillFormFields extends StatelessWidget {
  const BillFormFields({
    super.key,
    required this.nameController,
    required this.amountController,
    required this.notesController,
    required this.dueDay,
    required this.recurring,
    required this.onDueDayChanged,
    required this.onRecurringChanged,
    required this.onChanged,
  });

  final TextEditingController nameController;
  final TextEditingController amountController;
  final TextEditingController notesController;
  final int dueDay;
  final bool recurring;
  final ValueChanged<int> onDueDayChanged;
  final ValueChanged<bool> onRecurringChanged;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: nameController,
          maxLength: 100,
          decoration: const InputDecoration(
            hintText: 'e.g. Electricity',
            labelText: 'Bill name',
          ),
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: Spacing.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: '0.00',
                  labelText: 'Amount',
                  prefixText: '\$ ',
                ),
                onChanged: (_) => onChanged(),
              ),
            ),
            const SizedBox(width: Spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Due day', style: text.bodyMedium),
                  const SizedBox(height: Spacing.xs),
                  DropdownButtonFormField<int>(
                    initialValue: dueDay,
                    decoration: const InputDecoration(),
                    items: List.generate(31, (i) => i + 1)
                        .map((d) => DropdownMenuItem(
                              value: d,
                              child: Text('Day $d'),
                            ))
                        .toList(),
                    onChanged: (v) => onDueDayChanged(v ?? 1),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: Spacing.sm),
        TextField(
          controller: notesController,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'Optional notes...',
            labelText: 'Notes',
          ),
        ),
        SwitchListTile(
          title: const Text('Recurring monthly'),
          subtitle: const Text('Reset unpaid status each month'),
          value: recurring,
          onChanged: onRecurringChanged,
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }
}
