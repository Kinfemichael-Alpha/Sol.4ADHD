import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/app/solnest_app.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

void main() {
  testWidgets('welcome, home and library flow', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final controller = NestController(
      store: MemoryStore(),
      registry: MiniAppRegistry(buildMiniApps()),
    );
    await controller.load();
    final settings = AppSettings(controller.store);
    await tester.pumpWidget(SolnestApp(controller: controller, settings: settings));

    expect(find.text("What's hardest today?"), findsOneWidget);
    await tester.tap(find.text('Skip for now'));
    await tester.pumpAndSettle();

    expect(find.text('Your nest is empty'), findsOneWidget);
    await tester.tap(find.text('Add a tool'));
    await tester.pumpAndSettle();

    expect(find.text('Tool library'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Add First Step'));
    await tester.pumpAndSettle();
    expect(controller.isInstalled('first_step'), isTrue);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('First Step'), findsOneWidget);
    expect(find.text('Your nest is empty'), findsNothing);
  });
}
