import 'package:material_ui/material_ui.dart';

import '../../core/storage/key_value_store.dart';
import '../../core/theme/spacing.dart';
import '../../mini_apps/habits/data/habit_repository.dart';
import '../../mini_apps/reminders/data/reminder_repository.dart';
import 'today_wins.dart';

/// One quiet line on Home about what was finished today. Hidden at zero.
class TodayWinsLine extends StatefulWidget {
  const TodayWinsLine({super.key, required this.store, this.clock = DateTime.now});

  final KeyValueStore store;
  final DateTime Function() clock;

  @override
  State<TodayWinsLine> createState() => _TodayWinsLineState();
}

class _TodayWinsLineState extends State<TodayWinsLine> with WidgetsBindingObserver {
  String? _line;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    await widget.store.refresh();
    final log = await HabitRepository(widget.store).loadLog();
    final reminders = await ReminderRepository(widget.store).load();
    final line = todayWinsLine(todayWinCount(log, reminders, widget.clock()));
    if (mounted) setState(() => _line = line);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final line = _line;
    if (line == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: Text(line, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
