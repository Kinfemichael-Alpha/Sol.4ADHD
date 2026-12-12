import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/reset_repository.dart';
import '../../logic/reset_controller.dart';
import '../widgets/affirmation_card.dart';
import '../widgets/pattern_notice.dart';
import '../widgets/recent_reset_row.dart';
import '../widgets/reset_form.dart';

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
    _affirmation = ResetController
        .affirmations[_random.nextInt(ResetController.affirmations.length)];
    c.load();
  }

  @override
  void dispose() {
    _noteController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _logEntry() async {
    final c = _controller!;
    await c.saveEntry();
    c.resetSelection();
    _noteController.clear();
    setState(() {
      _affirmation = ResetController
          .affirmations[_random.nextInt(ResetController.affirmations.length)];
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Feeling logged. Be kind to yourself.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    final now = widget.clock?.call() ?? DateTime.now();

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
            AffirmationCard(text: _affirmation),
            const SizedBox(height: Spacing.xl),
            ResetForm(
              controller: c,
              noteController: _noteController,
              onSubmit: _logEntry,
            ),
            if (c.recentEntries.isNotEmpty) ...[
              const SizedBox(height: Spacing.xl),
              Text('Recent resets', style: text.titleMedium),
              const SizedBox(height: Spacing.sm),
              for (final entry in c.recentEntries)
                RecentResetRow(entry: entry, now: now),
            ],
            if (c.topFeeling.isNotEmpty) ...[
              const SizedBox(height: Spacing.lg),
              PatternNotice(feeling: c.topFeeling),
            ],
          ],
        ),
      ),
    );
  }
}
