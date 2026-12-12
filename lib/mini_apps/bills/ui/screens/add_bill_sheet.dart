import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../widgets/bill_form_fields.dart';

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
    final amount = double.tryParse(_amountController.text.trim());
    return _nameController.text.trim().isNotEmpty &&
        _amountController.text.trim().isNotEmpty &&
        amount != null &&
        amount > 0;
  }

  void _submit() {
    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) return;
    widget.onAdd(
      _nameController.text.trim(),
      amount,
      _dueDay,
      _notesController.text.trim(),
      _recurring,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: Spacing.screen,
        right: Spacing.screen,
        top: Spacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + Spacing.xl,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add bill', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: Spacing.lg),
            BillFormFields(
              nameController: _nameController,
              amountController: _amountController,
              notesController: _notesController,
              dueDay: _dueDay,
              recurring: _recurring,
              onDueDayChanged: (v) => setState(() => _dueDay = v),
              onRecurringChanged: (v) => setState(() => _recurring = v),
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: Spacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _isValid ? _submit : null,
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
      ),
    );
  }
}
