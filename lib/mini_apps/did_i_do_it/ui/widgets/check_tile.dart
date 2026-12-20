import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/check_item.dart';
import '../../logic/confirm_text.dart';

class CheckTile extends StatelessWidget {
  const CheckTile({
    super.key,
    required this.item,
    required this.last,
    required this.now,
    required this.onConfirm,
  });

  final CheckItem item;
  final DateTime? last;
  final DateTime now;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minVerticalPadding: Spacing.md,
        leading: Icon(item.icon),
        title: Text(item.label),
        subtitle: Text(confirmText(last, now)),
        trailing: FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(Spacing.tap, Spacing.tap)),
          onPressed: onConfirm,
          child: const Text('Done'),
        ),
      ),
    );
  }
}
