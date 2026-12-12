import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/body_double_repository.dart';
import '../../logic/body_double_controller.dart';
import '../widgets/partner_avatar.dart';

class BodyDoublingScreen extends StatefulWidget {
  const BodyDoublingScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<BodyDoublingScreen> createState() => _BodyDoublingScreenState();
}

class _BodyDoublingScreenState extends State<BodyDoublingScreen> {
  BodyDoubleController? _controller;
  final _taskController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = BodyDoubleController(BodyDoubleRepository(store), clock: widget.clock);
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

    return Scaffold(
      appBar: AppBar(
        title: Text('Body Doubling', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.state == PartnerState.idle || c.state == PartnerState.waiting) {
            return _buildSetup(context, c, text);
          }
          if (c.state == PartnerState.finished) {
            return _buildFinished(context, c, text);
          }
          return _buildActive(context, c, text);
        },
      ),
    );
  }

  Widget _buildSetup(BuildContext context, BodyDoubleController c, TextTheme text) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.screen),
      children: [
        const PartnerAvatar(size: 80),
        const SizedBox(height: Spacing.lg),
        Text(
          'Working alone is harder. Let\'s do it together.',
          style: text.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Spacing.xl),
        TextField(
          controller: _taskController,
          maxLength: 200,
          decoration: const InputDecoration(
            hintText: 'What will you work on?',
            labelText: 'Your task',
          ),
          onChanged: c.setTask,
        ),
        const SizedBox(height: Spacing.lg),
        Text('How long?', style: text.titleMedium),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [15, 25, 45, 60, 90].map((m) {
            final selected = c.durationMinutes == m;
            return ChoiceChip(
              label: Text('$m min'),
              selected: selected,
              onSelected: (_) => c.setDuration(m),
              selectedColor: SolnestColors.tintIris,
              labelStyle: TextStyle(
                color: selected ? SolnestColors.ink : null,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: Spacing.xl),
        FilledButton.icon(
          onPressed: c.task.isNotEmpty ? c.startSession : null,
          icon: const Icon(Icons.people_outline),
          label: const Text('Start together'),
          style: FilledButton.styleFrom(
            backgroundColor: SolnestColors.nest,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(Spacing.tap + 8),
          ),
        ),
        if (c.recentSessions.isNotEmpty) ...[
          const SizedBox(height: Spacing.xl),
          Text('Recent sessions', style: text.titleMedium),
          const SizedBox(height: Spacing.sm),
          for (final s in c.recentSessions)
            Padding(
              padding: const EdgeInsets.only(bottom: Spacing.sm),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline,
                      size: 20, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: Spacing.sm),
                  Expanded(child: Text(s.task, style: text.bodyLarge)),
                  Text('${s.durationMinutes}m', style: text.bodyMedium),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildActive(BuildContext context, BodyDoubleController c, TextTheme text) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const PartnerAvatar(size: 100),
          const SizedBox(height: Spacing.lg),
          Text(c.partnerMessage, style: text.bodyLarge, textAlign: TextAlign.center),
          const SizedBox(height: Spacing.md),
          Text(c.task, style: text.titleMedium, textAlign: TextAlign.center),
          const SizedBox(height: Spacing.xl),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.xl, vertical: Spacing.lg),
            decoration: BoxDecoration(
              color: SolnestColors.mist,
              borderRadius: BorderRadius.circular(Spacing.radius),
            ),
            child: Text(
              c.timeDisplay,
              style: text.displayMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: Spacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: c.finishEarly,
                icon: const Icon(Icons.flag),
                label: const Text('Finish'),
                style: FilledButton.styleFrom(
                  backgroundColor: SolnestColors.sun,
                  foregroundColor: SolnestColors.ink,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFinished(BuildContext context, BodyDoubleController c, TextTheme text) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.screen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const PartnerAvatar(size: 100),
          const SizedBox(height: Spacing.lg),
          Text('Session complete!', style: text.headlineMedium),
          const SizedBox(height: Spacing.sm),
          Text(
            'You worked on "${c.task}" for ${c.elapsedDisplay}.',
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.xl),
          FilledButton(
            onPressed: c.reset,
            style: FilledButton.styleFrom(
              backgroundColor: SolnestColors.nest,
              foregroundColor: Colors.white,
            ),
            child: const Text('Start another'),
          ),
        ],
      ),
    );
  }
}
