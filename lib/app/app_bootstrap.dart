import '../core/mini_app/mini_app_registry.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/storage/preferences_store.dart';
import 'installed_mini_apps.dart';

Future<NestController> bootstrap() async {
  final controller = NestController(
    store: await PreferencesStore.open(),
    registry: MiniAppRegistry(buildMiniApps()),
  );
  await controller.load();
  return controller;
}
