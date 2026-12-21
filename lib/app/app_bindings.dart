import 'package:material_ui/material_ui.dart';

import '../core/mini_app/nest_controller.dart';
import '../core/quick_actions/quick_action_source.dart';
import '../core/share/shared_text_source.dart';
import '../core/widget/home_widget_sink.dart';
import 'alarm/puzzle_gate.dart';
import 'home_widget/widget_sync_listener.dart';
import 'quick_actions/quick_action_listener.dart';
import 'share/share_listener.dart';
import 'transition/transition_listener.dart';

/// Platform entry points: share sheet, widget buttons, widget text sync.
class AppBindings extends StatelessWidget {
  const AppBindings({
    super.key,
    required this.controller,
    required this.shareSource,
    required this.quickActionSource,
    required this.widgetSink,
    required this.navigatorKey,
    required this.child,
  });

  final NestController controller;
  final SharedTextSource shareSource;
  final QuickActionSource quickActionSource;
  final HomeWidgetSink widgetSink;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  Widget build(BuildContext context) => ShareListener(
        controller: controller,
        source: shareSource,
        navigatorKey: navigatorKey,
        child: QuickActionListener(
          controller: controller,
          source: quickActionSource,
          navigatorKey: navigatorKey,
          child: TransitionListener(
            store: controller.store,
            child: PuzzleGate(
              store: controller.store,
              navigatorKey: navigatorKey,
              child: WidgetSyncListener(
                store: controller.store,
                sink: widgetSink,
                child: child,
              ),
            ),
          ),
        ),
      );
}
