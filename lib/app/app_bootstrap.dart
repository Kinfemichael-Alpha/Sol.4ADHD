import '../core/mini_app/mini_app_registry.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/settings/app_settings.dart';
import '../core/storage/preferences_store.dart';
import 'installed_mini_apps.dart';

Future<({NestController controller, AppSettings settings})> bootstrap() async {
  final store = await PreferencesStore.open();
  final controller = NestController(
    store: store,
    registry: MiniAppRegistry(buildMiniApps()),
  );
  final settings = AppSettings(store);
  await controller.load();
  await settings.load();
  return (controller: controller, settings: settings);
}
