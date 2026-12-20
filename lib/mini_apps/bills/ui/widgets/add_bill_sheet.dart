import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class NewBill {
  const NewBill(this.name, this.due, this.note, this.monthly);

  final String name;
  final DateTime due;
  final String note;
  final bool monthly;
}

Future<NewBill?> showAddBillSheet(BuildContext context) => showModalBottomSheet<NewBill>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddBillSheet(),
    );

class _AddBillSheet extends StatefulWidget {
  const _AddBillSheet();

  @override
  State<_AddBillSheet> createState() => _AddBillSheetState();
}

class _AddBillSheetState extends State<_AddBillSheet> {
  final _name = TextEditingController();
  final _note = TextEditingController();
  DateTime? _due;
  bool _monthly = false;

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(const Duration(days: 30)),
      lastDate: now.add(const Duration(days: 730)),
    );
    if (date != null) setState(() => _due = DateTime(date.year, date.month, date.day, 9));
  }

  @override
  Widget build(BuildContext context) {
    final ready = _name.text.trim().isNotEmpty && _due != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Spacing.screen, Spacing.screen, Spacing.screen,
        MediaQuery.of(context).viewInsets.bottom + Spacing.screen,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Bill name'),
          ),
          TextField(controller: _note, decoration: const InputDecoration(labelText: 'Amount note (optional)')),
          const SizedBox(height: Spacing.md),
          ActionChip(
            label: Text(_due == null ? 'Pick due date' : MaterialLocalizations.of(context).formatMediumDate(_due!)),
            onPressed: _pickDate,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Repeats every month'),
            value: _monthly,
            onChanged: (v) => setState(() => _monthly = v),
          ),
          SunButton(
            label: 'Add bill',
            onPressed: ready ? () => Navigator.pop(context, NewBill(_name.text, _due!, _note.text, _monthly)) : null,
          ),
        ],
      ),
    );
  }
}
