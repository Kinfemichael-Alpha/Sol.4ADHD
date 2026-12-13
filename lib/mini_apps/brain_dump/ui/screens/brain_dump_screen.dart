import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/resume_reload.dart';
import '../../data/thought_repository.dart';
import '../../logic/thoughts_controller.dart';
import '../widgets/thought_input.dart';
import '../widgets/thought_tile.dart';

class BrainDumpScreen extends StatefulWidget {
  const BrainDumpScreen({super.key});

  @override
  State<BrainDumpScreen> createState() => _BrainDumpScreenState();
}

class _BrainDumpScreenState extends State<BrainDumpScreen> with WidgetsBindingObserver, ResumeReload<BrainDumpScreen> {
  ThoughtsController? _controller;

  @override
  void onResume() => _controller?.load();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    _controller = ThoughtsController(ThoughtRepository(AppScope.of(context).store))..load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _breakDown(String text) {
    final scope = AppScope.of(context);
    scope.inbox.send(MiniAppHandoff(fromId: 'brain_dump', toId: 'first_step', payload: text));
    scope.openMiniApp(context, 'first_step');
  }

  void _remind(String text) {
    final scope = AppScope.of(context);
    scope.inbox.send(MiniAppHandoff(fromId: 'brain_dump', toId: 'reminders', payload: text));
    scope.openMiniApp(context, 'reminders');
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Brain Dump', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            ThoughtInput(onSave: controller.add),
            const SizedBox(height: Spacing.xl),
            if (controller.thoughts.isNotEmpty) Text('Saved', style: text.bodyMedium),
            const SizedBox(height: Spacing.sm),
            for (var i = 0; i < controller.thoughts.length; i++) ...[
              ThoughtTile(
                text: controller.thoughts[i],
                onBreakDown: () => _breakDown(controller.thoughts[i]),
                onRemind: () => _remind(controller.thoughts[i]),
                onDelete: () => controller.removeAt(i),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
