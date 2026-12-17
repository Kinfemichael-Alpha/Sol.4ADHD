import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/nest_controller.dart';
import '../../core/share/shared_text_source.dart';
import 'shared_thought.dart';

/// Checks for shared text at startup and whenever the app returns to the
/// foreground, saves it to Brain Dump and opens Brain Dump.
class ShareListener extends StatefulWidget {
  const ShareListener({
    super.key,
    required this.controller,
    required this.source,
    required this.navigatorKey,
    required this.child,
  });

  final NestController controller;
  final SharedTextSource source;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  State<ShareListener> createState() => _ShareListenerState();
}

class _ShareListenerState extends State<ShareListener>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    final raw = await widget.source.take();
    if (raw == null || !mounted) return;
    final controller = widget.controller;
    if (!await saveSharedThought(controller.store, raw)) return;
    if (!controller.onboarded) return;
    await controller.install('brain_dump');
    final app = controller.registry.byId('brain_dump');
    if (app == null) return;
    widget.navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: app.builder),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
