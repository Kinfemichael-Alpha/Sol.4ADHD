import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/focus_session_repository.dart';
import '../../logic/focus_session_controller.dart';
import '../widgets/focus_timer_display.dart';
import '../widgets/session_history_tile.dart';

class FocusSessionScreen extends StatefulWidget {
  const FocusSessionScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<FocusSessionScreen> createState() => _FocusSessionScreenState();
}

class _FocusSessionScreenState extends State<FocusSessionScreen> {
  FocusSessionController? _controller;
  final _taskController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = FocusSessionController(FocusSessionRepository(store), clock: widget.clock);
    _controller = c;
    c.load();
  }

  @override
  void dispose() {
    _taskController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Focus Session', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.phase == FocusPhase.idle) {
            return _buildSetup(context, c, text);
          }
          return _buildActive(context, c, text, colorScheme);
        },
      ),
    );
  }

  Widget _buildSetup(BuildContext context, FocusSessionController c, TextTheme text) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        Text('One task. One timer. No multitasking.', style: text.bodyLarge),
        const SizedBox(height: Spacing.xl),
        TextField(
          controller: _taskController,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'What are you focusing on?',
            labelText: 'Task',
          ),
          onChanged: c.setTask,
        ),
        const SizedBox(height: Spacing.lg),
        Text('Work duration', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [15, 25, 45, 60].map((m) {
            final selected = c.workMinutes == m;
            return ChoiceChip(
              label: Text('$m min'),
              selected: selected,
              onSelected: (_) => c.setWorkMinutes(m),
              selectedColor: SolnestColors.sun,
              labelStyle: TextStyle(
                color: selected ? SolnestColors.ink : null,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: Spacing.lg),
        Text('Break duration', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [5, 10, 15].map((m) {
            final selected = c.breakMinutes == m;
            return ChoiceChip(
              label: Text('$m min'),
              selected: selected,
              onSelected: (_) => c.setBreakMinutes(m),
              selectedColor: SolnestColors.tintMint,
              labelStyle: TextStyle(
                color: selected ? SolnestColors.ink : null,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: Spacing.xl),
        FilledButton.icon(
          onPressed: c.currentTask.isNotEmpty ? c.startWork : null,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Start focus'),
          style: FilledButton.styleFrom(
            backgroundColor: SolnestColors.sun,
            foregroundColor: SolnestColors.ink,
            minimumSize: const Size.fromHeight(Spacing.tap + 8),
          ),
        ),
        if (c.todaySessions.isNotEmpty) ...[
          const SizedBox(height: Spacing.xl),
          Text('Today', style: text.titleMedium),
          Text(
            '${c.todaySessions.length} session${c.todaySessions.length == 1 ? '' : 's'} · ${c.todayFocusMinutes} min focused',
            style: text.bodyMedium,
          ),
          const SizedBox(height: Spacing.sm),
          for (final s in c.todaySessions.reversed)
            SessionHistoryTile(session: s),
        ],
      ],
    );
  }

  Widget _buildActive(BuildContext context, FocusSessionController c, TextTheme text, ColorScheme colorScheme) {
    final isWork = c.phase == FocusPhase.working;
    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isWork ? c.currentTask : 'Break time',
            style: text.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.xl),
          FocusTimerDisplay(
            progress: c.progress,
            timeDisplay: c.timeDisplay,
            isWork: isWork,
          ),
          const SizedBox(height: Spacing.xl),
          if (isWork)
            Text(
              'Session ${c.completedInCycle + 1} of ${c.sessionsBeforeLongBreak}',
              style: text.bodyMedium,
            ),
          const SizedBox(height: Spacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!c.isRunning)
                FilledButton.icon(
                  onPressed: c.resume,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Resume'),
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.sun,
                    foregroundColor: SolnestColors.ink,
                  ),
                )
              else
                FilledButton.icon(
                  onPressed: c.pause,
                  icon: const Icon(Icons.pause),
                  label: const Text('Pause'),
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.nest,
                    foregroundColor: Colors.white,
                  ),
                ),
              const SizedBox(width: Spacing.md),
              OutlinedButton.icon(
                onPressed: c.skip,
                icon: const Icon(Icons.skip_next),
                label: const Text(isWork ? 'Finish' : 'Skip'),
              ),
              const SizedBox(width: Spacing.md),
              TextButton.icon(
                onPressed: c.stop,
                icon: const Icon(Icons.stop),
                label: const Text('Stop'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
