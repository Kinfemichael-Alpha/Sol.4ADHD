import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/today_repository.dart';
import '../../logic/today_controller.dart';
import '../widgets/today_item_tile.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> with WidgetsBindingObserver {
  TodayController? _controller;
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = TodayController(TodayRepository(store), clock: widget.clock);
    _controller = c;
    c.load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _controller?.load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _textController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final result = await _controller!.add(_textController.text);
    if (result == AddTodayResult.added) _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Today', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text(c.summaryText, style: text.bodyLarge),
            const SizedBox(height: Spacing.xs),
            Text(
              c.remainingSlots > 0
                  ? '${c.remainingSlots} slot${c.remainingSlots == 1 ? '' : 's'} left'
                  : 'That\'s enough for today.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: Spacing.lg),
            if (c.canAddMore) ...[
              Row(children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    maxLength: 200,
                    decoration: const InputDecoration(
                      hintText: 'One important thing...',
                    ),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: Spacing.sm),
                FilledButton(
                  onPressed: _add,
                  style: FilledButton.styleFrom(
                    backgroundColor: SolnestColors.sun,
                    foregroundColor: SolnestColors.ink,
                  ),
                  child: const Text('Add'),
                ),
              ]),
              const SizedBox(height: Spacing.md),
            ],
            if (c.todayItems.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Spacing.xl),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.wb_sunny_outlined,
                        size: 64,
                        color: SolnestColors.sun.withOpacity(0.5),
                      ),
                      const SizedBox(height: Spacing.md),
                      Text(
                        'What\'s one thing that\nwould make today good?',
                        style: text.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              for (final item in c.todayItems)
                TodayItemTile(
                  item: item,
                  onToggle: () => c.toggle(item),
                  onDelete: () => c.delete(item.id),
                ),
              if (c.doneItems.isNotEmpty) ...[
                const SizedBox(height: Spacing.lg),
                TextButton.icon(
                  onPressed: c.clearDone,
                  icon: const Icon(Icons.clear_all),
                  label: const Text('Clear completed'),
                ),
              ],
            ],
            const SizedBox(height: Spacing.xl),
            Container(
              padding: const EdgeInsets.all(Spacing.lg),
              decoration: BoxDecoration(
                color: SolnestColors.tintSun,
                borderRadius: BorderRadius.circular(Spacing.radius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Why only 3?', style: text.titleMedium),
                  const SizedBox(height: Spacing.xs),
                  Text(
                    'ADHD brains see everything as urgent. Picking just 3 things removes the noise and makes starting easier.',
                    style: text.bodyMedium?.copyWith(color: SolnestColors.ink),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
