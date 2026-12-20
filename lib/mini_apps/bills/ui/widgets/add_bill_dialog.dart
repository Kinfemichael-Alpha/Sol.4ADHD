import 'package:material_ui/material_ui.dart';

class NewBill {
  const NewBill({required this.name, required this.due, this.amount});

  final String name;
  final DateTime due;
  final String? amount;
}

Future<NewBill?> showAddBillDialog(BuildContext context) async {
  final name = TextEditingController();
  final amount = TextEditingController();
  var due = DateTime.now().add(const Duration(days: 1));

  final result = await showDialog<NewBill>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: const Text('New bill'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              maxLength: 80,
              decoration: const InputDecoration(labelText: 'Bill name'),
            ),
            TextField(
              controller: amount,
              maxLength: 40,
              decoration: const InputDecoration(labelText: 'Amount (optional note)'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Due ${_date(due)}'),
              trailing: const Icon(Icons.calendar_today_outlined),
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 5),
                  initialDate: due,
                );
                if (picked != null) setState(() => due = picked);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final clean = name.text.trim();
              if (clean.isEmpty) return;
              Navigator.of(context).pop(
                NewBill(name: clean, due: due, amount: amount.text.trim()),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    ),
  );

  name.dispose();
  amount.dispose();
  return result;
}

String _date(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
