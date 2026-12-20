import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/app/solnest_app.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/quick_actions/quick_action_source.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

class FakeQuickAction implements QuickActionSource {
  FakeQuickAction(this._action);

  String? _action;

  @override
  Future<String?> take() async {
    final action = _action;
    _action = null;
    return action;
  }
}

void main() {
  testWidgets('widget Start button opens First Step in one tap', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final controller = NestController(
      store: MemoryStore(),
      registry: MiniAppRegistry(buildMiniApps()),
    );
    await controller.load();
    await controller.finishOnboarding();

    await tester.pumpWidget(SolnestApp(
      controller: controller,
      settings: AppSettings(controller.store),
      quickActionSource: FakeQuickAction('start'),
    ));
    await tester.pumpAndSettle();

    expect(controller.isInstalled('first_step'), isTrue);
    expect(find.text('What feels too big?'), findsOneWidget);
  });
}
