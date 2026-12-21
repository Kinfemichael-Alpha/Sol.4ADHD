import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/nest_controller.dart';
import '../../core/quick_actions/quick_action.dart';
import '../../core/quick_actions/quick_action_source.dart';

/// Turns a home-screen widget button into the matching mini app in one tap.
class QuickActionListener extends StatefulWidget {
  const QuickActionListener({
    super.key,
    required this.controller,
    required this.source,
    required this.navigatorKey,
    required this.child,
  });

  final NestController controller;
  final QuickActionSource source;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  State<QuickActionListener> createState() => _QuickActionListenerState();
}

class _QuickActionListenerState extends State<QuickActionListener>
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
    final id = quickActionTarget(raw);
    if (id == null) return;
    await widget.controller.install(id);
    final app = widget.controller.registry.byId(id);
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
