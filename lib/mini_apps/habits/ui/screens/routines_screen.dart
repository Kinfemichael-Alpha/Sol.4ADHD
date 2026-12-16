import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../data/routine.dart';
import '../../data/routine_repository.dart';
import '../../logic/routine_rules.dart';
import '../../logic/routines_controller.dart';
import '../widgets/name_dialog.dart';
import 'routine_detail_screen.dart';

class RoutinesScreen extends StatefulWidget {
  const RoutinesScreen({super.key});

  @override
  State<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends State<RoutinesScreen> {
  RoutinesController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = AppScope.of(context).store;
    _controller = RoutinesController(RoutineRepository(store))..load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final name = await showTextInputDialog(
      context,
      title: 'New routine',
      label: 'Routine name',
      maxLength: routineNameMax,
    );
    if (name == null || !mounted) return;
    final id = await _controller!.addRoutine(name);
    if (id == null || !mounted) return;
    _open(id);
  }

  void _open(int id) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            RoutineDetailScreen(controller: _controller!, routineId: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Routines', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('New routine'),
      ),
      body: ListenableBuilder(
        listenable: _controller!,
        builder: (context, _) {
          final routines = _controller!.routines;
          if (routines.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(Spacing.screen),
              child: Text(
                'No routines yet. Make a morning or evening checklist.',
                style: text.bodyLarge,
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(Spacing.screen),
            children: [
              for (final r in routines) ...[
                SurfaceCard(
                  child: ListTile(
                    title: Text(r.name),
                    subtitle: Text(_summary(r)),
                    onTap: () => _open(r.id),
                    trailing: IconButton(
                      tooltip: 'Delete routine',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _controller!.deleteRoutine(r.id),
                    ),
                  ),
                ),
                const SizedBox(height: Spacing.md),
              ],
            ],
          );
        },
      ),
    );
  }

  String _summary(Routine r) {
    if (_controller!.isDone(r.id)) return 'Done today';
    final ticks = _controller!.ticksFor();
    final count = r.steps.where((s) => ticks.contains(s.id)).length;
    return '$count of ${r.steps.length} steps done today';
  }
}
