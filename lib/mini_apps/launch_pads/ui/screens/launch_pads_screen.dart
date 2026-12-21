import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../data/pad.dart';
import '../../data/pad_repository.dart';
import '../../logic/launch_controller.dart';
import '../widgets/pad_card.dart';

class LaunchPadsScreen extends StatefulWidget {
  const LaunchPadsScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<LaunchPadsScreen> createState() => _LaunchPadsScreenState();
}

class _LaunchPadsScreenState extends State<LaunchPadsScreen> {
  LaunchController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    _controller = LaunchController(PadRepository(store), clock: widget.clock)..load();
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
        title: Text('Launch pads', style: text.headlineMedium),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Text('Open one before you go. Ticks reset every day.', style: text.bodyLarge),
            const SizedBox(height: Spacing.md),
            for (final pad in defaultPads) PadCard(pad: pad, controller: c),
          ],
        ),
      ),
    );
  }
}
