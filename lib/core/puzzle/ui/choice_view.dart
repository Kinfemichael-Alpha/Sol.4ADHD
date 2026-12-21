import 'package:material_ui/material_ui.dart';

import '../../theme/spacing.dart';

/// Big tap targets, one per option.
class ChoiceView extends StatelessWidget {
  const ChoiceView({super.key, required this.options, required this.onPick});

  final List<String> options;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(bottom: Spacing.sm),
            child: SizedBox(
              width: double.infinity,
              height: Spacing.tap,
              child: OutlinedButton(onPressed: () => onPick(option), child: Text(option)),
            ),
          ),
      ],
    );
  }
}
