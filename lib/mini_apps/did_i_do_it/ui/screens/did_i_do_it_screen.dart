import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/check_item.dart';
import '../../data/confirm_repository.dart';
import '../../logic/did_it_controller.dart';
import '../widgets/check_tile.dart';

class DidIDoItScreen extends StatefulWidget {
  const DidIDoItScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<DidIDoItScreen> createState() => _DidIDoItScreenState();
}

class _DidIDoItScreenState extends State<DidIDoItScreen> {
  DidItController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    _controller = DidItController(ConfirmRepository(store), clock: widget.clock)..load();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Did I do it?', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Tap Done right after you do it. Later, check here.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            for (final item in defaultChecks)
              CheckTile(
                item: item,
                last: c.lastFor(item.id),
                now: c.now(),
                onConfirm: () => c.confirm(item.id),
              ),
            const SizedBox(height: Spacing.md),
            Text('A memory aid only. It is not medical advice.', style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
