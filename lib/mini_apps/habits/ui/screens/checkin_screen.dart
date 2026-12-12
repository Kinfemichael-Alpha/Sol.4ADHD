import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/checkin_repository.dart';
import '../../data/habit_repository.dart';
import '../../logic/habits_controller.dart';
import '../widgets/evening_checkin_view.dart';
import '../widgets/morning_checkin_view.dart';

class CheckinScreen extends StatefulWidget {
  const CheckinScreen({super.key});

  @override
  State<CheckinScreen> createState() => _CheckinScreenState();
}

class _CheckinScreenState extends State<CheckinScreen> {
  HabitsController? _controller;
  CheckinRepository? _checkin;
  bool _morning = DateTime.now().hour < 12;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    _controller = HabitsController(HabitRepository(scope.store))..load();
    _checkin = CheckinRepository(scope.store);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _record() async {
    final now = DateTime.now();
    if (_morning) {
      await _checkin!.markMorning(now);
    } else {
      await _checkin!.markEvening(now);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check in'),
        actions: [
          TextButton(
            onPressed: _record,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(Spacing.screen),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Morning')),
                ButtonSegment(value: false, label: Text('Evening')),
              ],
              selected: {_morning},
              onSelectionChanged: (s) => setState(() => _morning = s.first),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, _) => _morning
                  ? MorningCheckinView(controller: controller)
                  : EveningCheckinView(controller: controller),
            ),
          ),
        ],
      ),
    );
  }
}
