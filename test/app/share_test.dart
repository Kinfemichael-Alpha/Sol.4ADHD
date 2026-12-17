import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/app/installed_mini_apps.dart';
import 'package:solnest/app/share/shared_thought.dart';
import 'package:solnest/app/solnest_app.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/settings/app_settings.dart';
import 'package:solnest/core/share/shared_text_source.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/mini_apps/brain_dump/data/thought_repository.dart';

class FakeSharedText implements SharedTextSource {
  FakeSharedText(this._text);

  String? _text;

  @override
  Future<String?> take() async {
    final text = _text;
    _text = null;
    return text;
  }
}

void main() {
  test('shared text is trimmed, truncated and saved first', () async {
    final store = MemoryStore();
    await store.writeList(ThoughtRepository.key, ['old']);
    expect(await saveSharedThought(store, '   '), isFalse);
    expect(await saveSharedThought(store, '  Call Sam  '), isTrue);
    expect(await saveSharedThought(store, 'x' * 900), isTrue);

    final saved = await ThoughtRepository(store).load();
    expect(saved.length, 3);
    expect(saved[0].length, maxSharedThoughtLength);
    expect(saved[1], 'Call Sam');
    expect(saved[2], 'old');
  });

  testWidgets('shared text opens Brain Dump with the new thought', (tester) async {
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
      shareSource: FakeSharedText('Buy milk'),
    ));
    await tester.pumpAndSettle();

    expect(controller.isInstalled('brain_dump'), isTrue);
    expect(find.text('Buy milk'), findsOneWidget);
  });
}
