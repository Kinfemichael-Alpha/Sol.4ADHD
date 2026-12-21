import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/ambient/ambient_sound.dart';
import '../../../../core/ambient/channel_ambient_sound.dart';
import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../logic/focus_end_cue.dart';
import '../../logic/focus_return_nudge.dart';
import '../../logic/focus_timer_controller.dart';
import '../widgets/ambient_toggle.dart';
import '../widgets/focus_timer_view.dart';
import '../widgets/parking_lot.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({
    super.key,
    this.sound,
    this.clock = DateTime.now,
    this.scheduleReturn,
  });

  final AmbientSound? sound;
  final DateTime Function() clock;
  final Future<void> Function(DateTime)? scheduleReturn;

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  FocusTimerController? _controller;
  AmbientSound? _sound;
  KeyValueStore? _store;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = AppScope.of(context).store;
    _store = store;
    _sound = widget.sound ?? ChannelAmbientSound();
    final cue = FocusEndCue(store);
    final schedule =
        widget.scheduleReturn ?? (now) => scheduleReturnNudge(store, now);
    _controller = FocusTimerController(onFinished: () {
      unawaited(cue.play());
      unawaited(schedule(widget.clock()));
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Focus Bubble', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(Spacing.screen),
        children: [
          Text(
            'A quiet block. No streak, no Pomodoro pressure.',
            style: text.bodyLarge,
          ),
          const SizedBox(height: Spacing.md),
          ListenableBuilder(
            listenable: c,
            builder: (context, _) => FocusTimerView(
              controller: c,
              onToggle: c.toggle,
              onReset: c.reset,
              onSelect: (minutes) => c.select(minutes),
            ),
          ),
          const SizedBox(height: Spacing.md),
          AmbientToggle(sound: _sound!),
          const SizedBox(height: Spacing.md),
          ParkingLot(store: _store!),
          const SizedBox(height: Spacing.md),
          Text(
            'End cue follows Sound/Vibration settings. A local return nudge '
            'arrives after the short break.',
            style: text.bodySmall,
          ),
          const SizedBox(height: Spacing.sm),
          Text(
            'No account. No server. Nothing leaves this device.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
