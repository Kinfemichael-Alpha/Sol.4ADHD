import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/reset_repository.dart';
import '../../logic/reset_controller.dart';
import '../widgets/feeling_button.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {
  ResetController? _controller;
  final _noteController = TextEditingController();
  final _random = Random();
  late String _affirmation;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = ResetController(ResetRepository(store), clock: widget.clock);
    _controller = c;
    _affirmation = ResetController.affirmations[_random.nextInt(ResetController.affirmations.length)];
    c.load();
  }

  @override
  void dispose() {
    _noteController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Reset', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Container(
              padding: const EdgeInsets.all(Spacing.xl),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    SolnestColors.nest.withOpacity(0.1),
                    SolnestColors.tintIris,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(Spacing.radius),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.self_improvement,
                    size: 48,
                    color: SolnestColors.nest,
                  ),
                  const SizedBox(height: Spacing.md),
                  Text(
                    _affirmation,
                    style: text.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: Spacing.xl),
            Text('How are you feeling?', style: text.titleMedium),
            const SizedBox(height: Spacing.md),
            Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              children: ResetController.feelings.map((feeling) {
                final selected = c.selectedFeeling == feeling;
                return FeelingButton(
                  label: feeling,
                  selected: selected,
                  onTap: () => c.selectFeeling(feeling),
                );
              }).toList(),
            ),
            if (c.selectedFeeling.isNotEmpty) ...[
              const SizedBox(height: Spacing.lg),
              TextField(
                controller: _noteController,
                maxLength: 300,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'What\'s going on? (optional)',
                ),
                onChanged: c.setNote,
              ),
              const SizedBox(height: Spacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    await c.saveEntry();
                    c.resetSelection();
                    _noteController.clear();
                    setState(() {
                      _affirmation = ResetController
                          .affirmations[_random.nextInt(ResetController.affirmations.length)];
                    });
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Feeling logged. Be kind to yourself.'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Let it go'),
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.nest,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(Spacing.tap + 8),
                  ),
                ),
              ),
            ],
            if (c.recentEntries.isNotEmpty) ...[
              const SizedBox(height: Spacing.xl),
              Text('Recent resets', style: text.titleMedium),
              const SizedBox(height: Spacing.sm),
              for (final entry in c.recentEntries)
                Padding(
                  padding: const EdgeInsets.only(bottom: Spacing.xs),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Spacing.sm,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: SolnestColors.tintIris,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          entry.felt,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: SolnestColors.nest,
                          ),
                        ),
                      ),
                      const SizedBox(width: Spacing.sm),
                      Expanded(
                        child: Text(
                          entry.note.isNotEmpty ? entry.note : 'No note',
                          style: text.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        _formatTime(entry.timestamp),
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
            if (c.topFeeling.isNotEmpty) ...[
              const SizedBox(height: Spacing.lg),
              Container(
                padding: const EdgeInsets.all(Spacing.lg),
                decoration: BoxDecoration(
                  color: SolnestColors.mist,
                  borderRadius: BorderRadius.circular(Spacing.radius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pattern noticed', style: text.titleMedium),
                    const SizedBox(height: Spacing.xs),
                    Text(
                      'You often feel ${c.topFeeling.toLowerCase()}. That\'s okay. Awareness is the first step.',
                      style: text.bodyMedium?.copyWith(color: SolnestColors.ink),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
