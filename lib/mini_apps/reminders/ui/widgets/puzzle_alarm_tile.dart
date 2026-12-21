import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/puzzle/puzzle_kind.dart';
import '../../../../core/puzzle/puzzle_settings.dart';
import 'puzzle_settings_sheet.dart';

/// Shows the puzzle alarm level and opens its settings.
class PuzzleAlarmTile extends StatefulWidget {
  const PuzzleAlarmTile({super.key, this.onChanged});

  final VoidCallback? onChanged;

  @override
  State<PuzzleAlarmTile> createState() => _PuzzleAlarmTileState();
}

class _PuzzleAlarmTileState extends State<PuzzleAlarmTile> {
  PuzzleSettings? _settings;
  int _level = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_settings != null) return;
    final settings = PuzzleSettings(AppScope.of(context).store);
    _settings = settings;
    settings.level().then((v) {
      if (mounted) setState(() => _level = v);
    });
  }

  Future<void> _open() async {
    final settings = _settings!;
    final level = await settings.level();
    final kinds = await settings.kinds();
    if (!mounted) return;
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PuzzleSettingsSheet(settings: settings, level: level, kinds: kinds),
    );
    if (saved != true) return;
    final updated = await settings.level();
    if (mounted) setState(() => _level = updated);
    widget.onChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.extension_outlined),
        title: const Text('Puzzle alarm'),
        subtitle: Text(_level == 0 ? 'Off. Tap to choose a puzzle level.' : levelNames[_level]),
        onTap: _open,
      ),
    );
  }
}
