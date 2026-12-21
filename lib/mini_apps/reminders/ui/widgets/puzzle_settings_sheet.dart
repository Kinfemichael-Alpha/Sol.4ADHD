import 'package:material_ui/material_ui.dart';

import '../../../../core/puzzle/puzzle_kind.dart';
import '../../../../core/puzzle/puzzle_settings.dart';
import '../../../../core/puzzle/ui/puzzle_screen.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/sun_button.dart';

class PuzzleSettingsSheet extends StatefulWidget {
  const PuzzleSettingsSheet({super.key, required this.settings, required this.level, required this.kinds});

  final PuzzleSettings settings;
  final int level;
  final Set<PuzzleKind> kinds;

  @override
  State<PuzzleSettingsSheet> createState() => _PuzzleSettingsSheetState();
}

class _PuzzleSettingsSheetState extends State<PuzzleSettingsSheet> {
  late int _level = widget.level;
  late Set<PuzzleKind> _kinds = {...widget.kinds};

  void _try() => Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (c) => PuzzleScreen(
          level: _level == 0 ? 1 : _level,
          kinds: _kinds,
          title: 'Try a puzzle',
          allowCancel: true,
          onSolved: () => Navigator.of(c).pop(),
        ),
      ));

  Future<void> _save() async {
    await widget.settings.setLevel(_level);
    await widget.settings.setKinds(_kinds);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Puzzle alarm', style: text.titleLarge),
          const SizedBox(height: Spacing.sm),
          const Text('To press Done, Snooze or Tomorrow on a reminder alert, solve a puzzle first.'),
          const SizedBox(height: Spacing.md),
          Wrap(spacing: Spacing.sm, children: [
            for (var i = 0; i < levelNames.length; i++)
              ChoiceChip(
                label: Text(levelNames[i]),
                selected: _level == i,
                onSelected: (_) => setState(() => _level = i),
              ),
          ]),
          const SizedBox(height: Spacing.md),
          Text('Kinds (none selected = a mix of all)', style: text.titleSmall),
          Wrap(spacing: Spacing.sm, children: [
            for (final k in PuzzleKind.values)
              FilterChip(
                label: Text(k.label),
                selected: _kinds.contains(k),
                onSelected: (on) => setState(() => on ? _kinds.add(k) : _kinds.remove(k)),
              ),
          ]),
          const SizedBox(height: Spacing.md),
          TextButton(onPressed: _try, child: const Text('Try a puzzle')),
          SunButton(label: 'Save', onPressed: _save),
        ],
      ),
    );
  }
}
