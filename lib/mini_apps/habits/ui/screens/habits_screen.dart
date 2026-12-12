import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/habit_repository.dart';
import '../../logic/habits_controller.dart';
import '../widgets/add_habit_sheet.dart';
import '../widgets/habit_tile.dart';
import 'checkin_screen.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> with WidgetsBindingObserver {
  HabitsController? _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    _controller = HabitsController(HabitRepository(scope.store))..load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _controller?.load();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final result = await showAddHabitSheet(context);
    if (result != null) {
      await _controller!.add(result.name, tiny: result.tiny);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Habits', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CheckinScreen()),
            ),
            child: const Text('Check in'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('New habit'),
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Build one small habit at a time.', style: text.bodyLarge),
            const SizedBox(height: Spacing.lg),
            if (controller.habits.isEmpty)
              Text('No habits yet. Add one and check it off today.',
                  style: text.bodyLarge),
            for (final h in controller.habits) ...[
              HabitTile(controller: controller, habit: h),
              const SizedBox(height: Spacing.md),
            ],
          ],
        ),
      ),
    );
  }
}