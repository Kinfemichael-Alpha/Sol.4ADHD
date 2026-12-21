import 'package:material_ui/material_ui.dart';

import '../../logic/decision_controller.dart';
import 'decision_body.dart';

class DecisionScaffold extends StatelessWidget {
  const DecisionScaffold({
    super.key,
    required this.controller,
    required this.index,
    required this.seconds,
    required this.note,
    required this.picked,
    required this.onSelect,
    required this.onPick,
    required this.onUsual,
    required this.onAdd,
    required this.onUse,
  });

  final DecisionController controller;
  final int index;
  final int seconds;
  final String? note;
  final String? picked;
  final ValueChanged<int> onSelect;
  final ValueChanged<String> onPick;
  final ValueChanged<String?> onUsual;
  final Future<bool> Function({
    required String question,
    required List<String> options,
  }) onAdd;
  final ValueChanged<String> onUse;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text('Enough', style: Theme.of(context).textTheme.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final items = controller.items;
          if (items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return DecisionBody(
            items: items,
            index: index < items.length ? index : 0,
            seconds: seconds,
            note: note,
            picked: picked,
            onSelect: onSelect,
            onPick: onPick,
            onUsual: onUsual,
            onAdd: onAdd,
            onUse: onUse,
          );
        },
      ),
    );
  }
}
