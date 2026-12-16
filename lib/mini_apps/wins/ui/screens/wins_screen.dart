import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/win_repository.dart';
import '../../logic/wins_controller.dart';
import '../widgets/day_wins_section.dart';
import '../widgets/win_tile.dart';

class WinsScreen extends StatefulWidget {
  const WinsScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<WinsScreen> createState() => _WinsScreenState();
}

class _WinsScreenState extends State<WinsScreen> with WidgetsBindingObserver {
  WinsController? _controller;
  final _text = TextEditingController();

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
    final c = WinsController(WinRepository(store), clock: widget.clock);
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
    _text.dispose();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final result = await _controller!.add(_text.text);
    if (result == AddWinResult.added) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Wins', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Small wins count.', style: text.bodyLarge),
            const SizedBox(height: Spacing.sm),
            Row(children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _text,
                  maxLength: 200,
                  decoration: const InputDecoration(labelText: 'A small win'),
                  onSubmitted: (_) => _add(),
                ),
              ),
              const SizedBox(width: Spacing.sm),
              Flexible(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(Spacing.tap, Spacing.tap),
                  ),
                  onPressed: c.canAddToday ? _add : null,
                  child: const Text('Add win'),
                ),
              ),
            ]),
            if (!c.canAddToday) Text('Three wins is enough for today.', style: text.bodySmall),
            const SizedBox(height: Spacing.md),
            Text('Today', style: text.titleMedium),
            if (c.todayWins.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: Spacing.sm),
                child: Text('No wins yet.'),
              ),
            for (final w in c.todayWins) WinTile(win: w, onDelete: () => c.delete(w.id)),
            const SizedBox(height: Spacing.lg),
            Text('Last 7 days', style: text.titleMedium),
            const SizedBox(height: Spacing.sm),
            for (final day in c.last7Days()) DayWinsSection(day: day, controller: c),
          ],
        ),
      ),
    );
  }
}
