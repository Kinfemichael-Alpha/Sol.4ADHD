import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../logic/move_form_tips.dart';

class MoveFormTipsScreen extends StatelessWidget {
  const MoveFormTipsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        for (var index = 0; index < moveFormTips.length; index++) ...[
          Text('${index + 1}. ${moveFormTips[index]}'),
          const SizedBox(height: Spacing.md),
        ],
        TextButton(onPressed: onBack, child: const Text('Back to Move')),
      ],
    );
  }
}
