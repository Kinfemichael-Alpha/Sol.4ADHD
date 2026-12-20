import 'package:material_ui/material_ui.dart';

import 'step_list.dart';

/// The step list, with a "Suggest tiny steps" button while the list is empty.
class StepListWithSuggest extends StatelessWidget {
  const StepListWithSuggest({
    super.key,
    required this.steps,
    required this.onRemove,
    required this.onSuggest,
  });

  final List<String> steps;
  final ValueChanged<int> onRemove;
  final VoidCallback onSuggest;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StepList(steps: steps, onRemove: onRemove),
        if (steps.isEmpty)
          OutlinedButton(onPressed: onSuggest, child: const Text('Suggest tiny steps')),
      ],
    );
  }
}
