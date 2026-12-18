import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../logic/spoken_remaining.dart';
import '../../logic/timer_controller.dart';
import '../widgets/preset_row.dart';
import '../widgets/sun_dial.dart';

class VisualTimerScreen extends StatefulWidget {
  const VisualTimerScreen({super.key});

  @override
  State<VisualTimerScreen> createState() => _VisualTimerScreenState();
}

class _VisualTimerScreenState extends State<VisualTimerScreen> {
  final TimerController _controller = TimerController();
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _controller.tick());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: SolnestColors.ink,
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: SolnestColors.nightText,
          title: Text(
            'Visual Timer',
            style: lexend(28, FontWeight.w600, SolnestColors.nightText),
          ),
        ),
        body: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.screen),
              child: Column(
                children: [
                  SunDial(fraction: _controller.fraction),
                  const SizedBox(height: Spacing.sm),
                  Text(
                    _controller.clock,
                    style: lexend(56, FontWeight.w600, SolnestColors.nightText, 1.1),
                  ),
                  const SizedBox(height: Spacing.xs),
                  Text(
                    spokenRemaining(Duration(seconds: _controller.remaining)),
                    style: lexend(18, FontWeight.w500, SolnestColors.nightText),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Spacing.xs),
                  Text(
                    _controller.finished ? 'Well done.' : 'A full circle is 60 minutes',
                    style: lexend(13, FontWeight.w400, SolnestColors.nightMuted),
                  ),
                  const SizedBox(height: Spacing.xl),
                  PresetRow(controller: _controller),
                  const Spacer(),
                  SunButton(
                    label: _controller.running ? 'Pause' : 'Start',
                    onPressed: _controller.finished ? null : _controller.toggle,
                  ),
                  TextButton(
                    onPressed: _controller.reset,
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
