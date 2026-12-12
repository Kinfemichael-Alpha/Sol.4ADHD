import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class NewHabit {
  const NewHabit(this.name, this.tiny);

  final String name;
  final String tiny;
}

Future<NewHabit?> showAddHabitSheet(BuildContext context) {
  return showModalBottomSheet<NewHabit>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _AddHabitSheet(),
  );
}

class _AddHabitSheet extends StatefulWidget {
  const _AddHabitSheet();

  @override
  State<_AddHabitSheet> createState() => _AddHabitSheetState();
}

class _AddHabitSheetState extends State<_AddHabitSheet> {
  final _name = TextEditingController();
  final _tiny = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _tiny.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Spacing.screen,
        Spacing.screen,
        Spacing.screen,
        MediaQuery.of(context).viewInsets.bottom + Spacing.screen,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Habit name'),
          ),
          const SizedBox(height: Spacing.md),
          TextField(
            controller: _tiny,
            decoration: const InputDecoration(labelText: 'Tiny version'),
          ),
          const SizedBox(height: Spacing.lg),
          SunButton(
            label: 'Add habit',
            onPressed: () => Navigator.pop(
              context,
              NewHabit(_name.text, _tiny.text),
            ),
          ),
        ],
      ),
    );
  }
}