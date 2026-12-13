import 'package:flutter/widgets.dart';

import 'app/solnest_app.dart';
import 'app/app_bootstrap.dart';
import 'core/settings/app_settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = await bootstrap();
  final settings = AppSettings(controller.store);
  await settings.load();
  runApp(SolnestApp(controller: controller, settings: settings));
}
