import 'package:material_ui/material_ui.dart';

import '../../core/notifications/launch_response.dart';
import '../../core/puzzle/alarm_gate.dart';
import '../../core/puzzle/puzzle_generator.dart';
import '../../core/puzzle/puzzle_settings.dart';
import '../../core/puzzle/ui/puzzle_screen.dart';
import '../../core/storage/key_value_store.dart';
import '../../mini_apps/reminders/data/local_notification_scheduler.dart';
import '../../mini_apps/reminders/data/reminder_repository.dart';
import '../../mini_apps/reminders/data/reminder_scheduler.dart';
import '../../mini_apps/reminders/logic/reminder_actions.dart';

/// Shows a puzzle when a reminder button needs one, then applies the action.
class PuzzleGate extends StatefulWidget {
  const PuzzleGate({
    super.key,
    required this.store,
    required this.navigatorKey,
    required this.child,
    this.schedulerFor,
    this.generator,
  });

  final KeyValueStore store;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;
  final ReminderScheduler Function(KeyValueStore store)? schedulerFor;
  final PuzzleGenerator? generator;

  @override
  State<PuzzleGate> createState() => _PuzzleGateState();
}

class _PuzzleGateState extends State<PuzzleGate> {
  bool _open = false;

  @override
  void initState() {
    super.initState();
    pendingAlarm.addListener(_onPending);
    WidgetsBinding.instance.addPostFrameCallback((_) => _launch());
  }

  Future<void> _launch() async {
    final response = await takeLaunchResponse();
    final id = int.tryParse(response?.payload ?? '');
    final action = response?.actionId;
    if (id == null || action == null || action.isEmpty) return;
    await _handle(id, action);
  }

  void _onPending() {
    final pending = pendingAlarm.value;
    if (pending == null) return;
    pendingAlarm.value = null;
    _handle(pending.id, pending.action);
  }

  Future<void> _apply(int id, String action) => applyAction(
        repository: ReminderRepository(widget.store),
        scheduler: (widget.schedulerFor ?? (s) => LocalNotificationScheduler(store: s))(widget.store),
        id: id,
        action: action,
        now: DateTime.now(),
      );

  Future<void> _handle(int id, String action) async {
    if (_open) return;
    final settings = PuzzleSettings(widget.store);
    final level = await settings.level();
    if (level == 0) return _apply(id, action);
    final nav = widget.navigatorKey.currentState;
    if (nav == null || !mounted) return;
    final kinds = await settings.kinds();
    _open = true;
    await nav.push(MaterialPageRoute<void>(
      builder: (context) => PuzzleScreen(
        level: level,
        kinds: kinds,
        generator: widget.generator,
        onSolved: () async {
          await _apply(id, action);
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    ));
    _open = false;
  }

  @override
  void dispose() {
    pendingAlarm.removeListener(_onPending);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
