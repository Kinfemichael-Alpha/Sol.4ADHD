import 'package:flutter_test/flutter_test.dart';
import 'package:solnest/core/mini_app/mini_app_registry.dart';
import 'package:solnest/core/mini_app/nest_controller.dart';
import 'package:solnest/core/storage/memory_store.dart';
import 'package:solnest/app/installed_mini_apps.dart';

NestController makeController(MemoryStore store) =>
    NestController(store: store, registry: MiniAppRegistry(buildMiniApps()));

void main() {
  test('starts empty and not onboarded', () async {
    final controller = makeController(MemoryStore());
    await controller.load();
    expect(controller.installed, isEmpty);
    expect(controller.onboarded, isFalse);
  });

  test('install and remove persist', () async {
    final store = MemoryStore();
    final controller = makeController(store);
    await controller.load();
    await controller.install('first_step');
    await controller.install('first_step');
    expect(controller.installed.map((a) => a.id), ['first_step']);

    final reloaded = makeController(store);
    await reloaded.load();
    expect(reloaded.isInstalled('first_step'), isTrue);

    await reloaded.remove('first_step');
    expect(reloaded.installed, isEmpty);
  });

  test('unknown ids are ignored', () async {
    final controller = makeController(MemoryStore());
    await controller.load();
    await controller.install('nope');
    expect(controller.installed, isEmpty);
  });

  test('onboarding installs the chosen tool', () async {
    final controller = makeController(MemoryStore());
    await controller.load();
    await controller.finishOnboarding(firstToolId: 'visual_timer');
    expect(controller.onboarded, isTrue);
    expect(controller.isInstalled('visual_timer'), isTrue);
  });

  test('restarting onboarding keeps installed tools', () async {
    final store = MemoryStore();
    final controller = makeController(store);
    await controller.load();
    await controller.finishOnboarding(firstToolId: 'visual_timer');

    await controller.restartOnboarding();
    expect(controller.onboarded, isFalse);
    expect(controller.isInstalled('visual_timer'), isTrue);

    final reloaded = makeController(store);
    await reloaded.load();
    expect(reloaded.onboarded, isFalse);
  });
}
