import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class MoveFinishedView extends StatelessWidget {
  const MoveFinishedView({super.key, required this.onReset, this.subtitle});

  final VoidCallback onReset;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Well done', style: TextStyle(fontSize: 32)),
            if (subtitle != null) ...[
              const SizedBox(height: Spacing.sm),
              Text(subtitle!),
            ],
            const SizedBox(height: Spacing.lg),
            SunButton(label: 'Start again', onPressed: onReset),
          ],
        ),
      ),
    );
  }
}
