import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../data/win.dart';

class WinTile extends StatelessWidget {
  const WinTile({super.key, required this.win, required this.onDelete});

  final Win win;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(win.text),
      trailing: IconButton(
        icon: const Icon(Icons.close),
        tooltip: 'Delete',
        constraints: const BoxConstraints(minWidth: Spacing.tap, minHeight: Spacing.tap),
        onPressed: onDelete,
      ),
    );
  }
}
