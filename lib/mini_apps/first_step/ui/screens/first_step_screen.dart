import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/mini_app/mini_app_handoff.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/resume_reload.dart';
import '../../../../core/widgets/sun_button.dart';
import '../../data/first_step_repository.dart';
import '../../logic/first_step_controller.dart';
import '../widgets/current_step_card.dart';
import '../widgets/shrink_dialog.dart';
import '../widgets/step_list_with_suggest.dart';
import '../widgets/text_prompt.dart';

class FirstStepScreen extends StatefulWidget {
  const FirstStepScreen({super.key});

  @override
  State<FirstStepScreen> createState() => _FirstStepScreenState();
}

class _FirstStepScreenState extends State<FirstStepScreen> with WidgetsBindingObserver, ResumeReload<FirstStepScreen> {
  FirstStepController? _controller;

  @override
  void onResume() => _controller?.load();
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final scope = AppScope.of(context);
    final controller = _controller = FirstStepController(FirstStepRepository(scope.store));
    controller.load().then((_) {
      final handoff = scope.inbox.take('first_step');
      if (handoff != null) controller.setTask(handoff.payload);
    });
  }

  @override
  void dispose() {
    _controller?.dispose(); super.dispose();
  }

  Future<void> _shrink() async {
    final smaller = await askSmallerStep(context);
    if (smaller != null) await _controller!.shrink(smaller);
  }

  void _remind() => AppScope.of(context)
    ..inbox.send(MiniAppHandoff(fromId: 'first_step', toId: 'reminders', payload: _controller!.currentStep))
    ..openMiniApp(context, 'reminders');

  List<Widget> _body(FirstStepController c) {
    final text = Theme.of(context).textTheme;
    switch (c.phase) {
      case FirstStepPhase.askTask:
        return [
          TextPrompt(
            title: 'What feels too big?',
            hint: 'For example: file my taxes',
            button: 'Next',
            onSubmit: c.setTask,
          ),
        ];
      case FirstStepPhase.planSteps:
        return [
          Text(c.task, style: text.titleLarge),
          const SizedBox(height: Spacing.sm),
          Text('Add tiny steps, in order. The first should take about a minute.', style: text.bodyLarge),
          const SizedBox(height: Spacing.lg),
          StepListWithSuggest(steps: c.steps, onRemove: c.removeStep, onSuggest: c.suggestSteps),
          TextPrompt(title: 'Next step', hint: 'Something small', button: 'Add step', onSubmit: c.addStep),
          const SizedBox(height: Spacing.lg),
          SunButton(label: 'Start with step 1', onPressed: c.steps.isEmpty ? null : c.begin),
        ];
      case FirstStepPhase.doing:
        return [
          Text(c.task, style: text.bodyMedium),
          const SizedBox(height: Spacing.md),
          CurrentStepCard(number: c.index + 1, total: c.steps.length, step: c.currentStep),
          const SizedBox(height: Spacing.lg),
          SunButton(label: 'Done', onPressed: c.done),
          const SizedBox(height: Spacing.sm),
          OutlinedButton(onPressed: _shrink, child: const Text('Make it smaller')),
          TextButton(
            onPressed: () => AppScope.of(context).openMiniApp(context, 'visual_timer'),
            child: const Text('Open the timer'),
          ),
          TextButton(onPressed: _remind, child: const Text('Remind me later')),
        ];
      case FirstStepPhase.finished:
        return [
          Text('All steps done.', style: text.titleLarge),
          const SizedBox(height: Spacing.sm),
          Text('You started, and you got through it.', style: text.bodyLarge),
          const SizedBox(height: Spacing.xl),
          SunButton(label: 'Start something new', onPressed: c.startOver),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text('First Step', style: Theme.of(context).textTheme.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: _body(controller),
        ),
      ),
    );
  }
}
