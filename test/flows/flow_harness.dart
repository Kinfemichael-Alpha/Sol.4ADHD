import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/app/solnest_app.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/storage/memory_store.dart';

class FlowApp {
  const FlowApp(this.store, this.controller, this.settings);

  final MemoryStore store;
  final NestController controller;
  final AppSettings settings;
}

/// Mounts the full app on a tall phone-sized test view.
Future<FlowApp> pumpFlowApp(WidgetTester tester, {MemoryStore? store}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final s = store ?? MemoryStore();
  final controller = NestController(
    store: s,
    registry: MiniAppRegistry(buildMiniApps()),
  );
  await controller.load();
  final settings = AppSettings(s);
  await tester.pumpWidget(SolnestApp(controller: controller, settings: settings));
  await tester.pumpAndSettle();
  return FlowApp(s, controller, settings);
}

Future<void> skipWelcome(WidgetTester tester) async {
  await tester.tap(find.text('Skip for now'));
  await tester.pumpAndSettle();
}

/// Installs a mini app through the Tool library and returns to Home.
Future<void> addFromLibrary(WidgetTester tester, String name) async {
  await tester.tap(find.text('Add a tool'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Add $name'));
  await tester.pumpAndSettle();
  await tester.pageBack();
  await tester.pumpAndSettle();
}
