import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/transition/transition_recorder.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/park_thought_button.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../data/duration_memory.dart';
import '../../logic/spoken_remaining.dart';
import '../../logic/timer_controller.dart';
import '../../logic/timer_end_cue.dart';
import '../widgets/preset_row.dart';
import '../widgets/sun_dial.dart';
import '../widgets/typical_line.dart';
import '../widgets/wrap_up_notice.dart';

class VisualTimerScreen extends StatefulWidget {
  const VisualTimerScreen({super.key});

  @override
  State<VisualTimerScreen> createState() => _VisualTimerScreenState();
}

class _VisualTimerScreenState extends State<VisualTimerScreen> {
  TimerController? _controller;
  TimerEndCue? _cue;
  DurationMemory? _memory;
  Timer? _ticker;
  KeyValueStore? _store;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    try {
      final scope = AppScope.of(context);
      _store = scope.store;
      _cue = TimerEndCue(scope.store);
      _memory = DurationMemory(scope.store);
    } catch (_) {
      _cue = null;
    }
    _controller = TimerController(onGoalReached: _onGoal);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _controller?.tick());
  }

  void _onGoal() {
    _cue?.play();
    _memory?.record(_controller!.minutes);
    final store = _store;
    if (store != null) recordTimerFinished(store);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    return Theme(
      data: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: SolnestColors.ink,
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: SolnestColors.nightText,
          title: Text('Visual Timer', style: lexend(28, FontWeight.w600, SolnestColors.nightText)),
        ),
        body: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.screen),
              child: Column(
                children: [
                  SunDial(fraction: controller.fraction),
                  const SizedBox(height: Spacing.sm),
                  Text(controller.clock, style: lexend(56, FontWeight.w600, SolnestColors.nightText, 1.1)),
                  const SizedBox(height: Spacing.xs),
                  Text(spokenRemaining(Duration(seconds: controller.remaining)),
                      style: lexend(18, FontWeight.w500, SolnestColors.nightText), textAlign: TextAlign.center),
                  const SizedBox(height: Spacing.xs),
                  WrapUpNotice(seconds: controller.remaining),
                  Text(controller.finished ? 'Well done.' : 'A full circle is 60 minutes',
                      style: lexend(13, FontWeight.w400, SolnestColors.nightMuted)),
                  TypicalLine(memory: _memory, controller: controller),
                  const SizedBox(height: Spacing.xl),
                  PresetRow(controller: controller),
                  const Spacer(),
                  SunButton(
                    label: controller.running ? 'Pause' : 'Start',
                    onPressed: controller.finished ? null : controller.toggle,
                  ),
                  const ParkThoughtButton(color: SolnestColors.nightText),
                  TextButton(
                    onPressed: controller.reset,
                    child: const Text('Reset', style: TextStyle(color: SolnestColors.nightText)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}