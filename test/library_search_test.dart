import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/features/library/library_screen.dart';

void main() {
  testWidgets('library search filters the tool list', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final controller = NestController(
      store: MemoryStore(),
      registry: MiniAppRegistry(buildMiniApps()),
    );
    await controller.load();
    await tester.pumpWidget(
      MaterialApp(home: LibraryScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bills'), findsOneWidget);
    expect(find.text('First Step'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'bills');
    await tester.pumpAndSettle();
    expect(find.text('Bills'), findsOneWidget);
    expect(find.text('First Step'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.textContaining('No tools match'), findsOneWidget);
  });
}
