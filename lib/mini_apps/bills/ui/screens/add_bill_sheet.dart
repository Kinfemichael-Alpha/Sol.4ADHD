import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

class AddBillSheet extends StatefulWidget {
  const AddBillSheet({
    super.key,
    required this.onAdd,
  });

  final void Function(String name, double amount, int dueDay, String notes, bool recurring)
      onAdd;

  @override
  State<AddBillSheet> createState() => _AddBillSheetState();
}

class _AddBillSheetState extends State<AddBillSheet> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  int _dueDay = 1;
  bool _recurring = true;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool get _isValid {
    return _nameController.text.trim().isNotEmpty &&
        _amountController.text.trim().isNotEmpty &&
        double.tryParse(_amountController.text.trim()) != null;
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        left: Spacing.screen,
        right: Spacing.screen,
        top: Spacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + Spacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add bill', style: text.headlineMedium),
          const SizedBox(height: Spacing.lg),
          TextField(
            controller: _nameController,
            maxLength: 100,
            decoration: const InputDecoration(
              hintText: 'e.g. Electricity',
              labelText: 'Bill name',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: Spacing.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: '0.00',
                    labelText: 'Amount',
                    prefixText: '\$ ',
                  ),
                  onChanged: (_) => setState(() {}),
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
                      initialValue: _dueDay,
                      decoration: const InputDecoration(),
                      items: List.generate(31, (i) => i + 1)
                          .map((d) => DropdownMenuItem(
                                value: d,
                                child: Text('Day $d'),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => _dueDay = v ?? 1),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          TextField(
            controller: _notesController,
            maxLength: 200,
            decoration: const InputDecoration(
              hintText: 'Optional notes...',
              labelText: 'Notes',
            ),
          ),
          SwitchListTile(
            title: const Text('Recurring monthly'),
            subtitle: const Text('Reset unpaid status each month'),
            value: _recurring,
            onChanged: (v) => setState(() => _recurring = v),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: Spacing.lg),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _isValid
                  ? () {
                      final amount = double.parse(_amountController.text.trim());
                      widget.onAdd(
                        _nameController.text.trim(),
                        amount,
                        _dueDay,
                        _notesController.text.trim(),
                        _recurring,
                      );
                      Navigator.pop(context);
                    }
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: SolnestColors.sun,
                foregroundColor: SolnestColors.ink,
                minimumSize: const Size.fromHeight(Spacing.tap + 8),
              ),
              child: const Text('Add bill'),
            ),
          ),
        ],
      ),
    );
  }
}
