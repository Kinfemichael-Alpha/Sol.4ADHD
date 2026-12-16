import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../data/energy_repository.dart';
import '../../data/habit_repository.dart';
import '../../logic/energy_controller.dart';
import '../../logic/habits_controller.dart';
import '../widgets/add_habit_sheet.dart';
import '../widgets/habits_list.dart';
import 'checkin_screen.dart';
import 'routines_screen.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen>
    with WidgetsBindingObserver {
  HabitsController? _controller;
  LowEnergyController? _energy;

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
    _energy = LowEnergyController(EnergyRepository(scope.store))..load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _controller?.load();
      _energy?.load();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _energy?.dispose();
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
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Habits', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RoutinesScreen()),
            ),
            child: const Text('Routines'),
          ),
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
      body: HabitsList(controller: _controller!, energy: _energy!),
    );
  }
}
