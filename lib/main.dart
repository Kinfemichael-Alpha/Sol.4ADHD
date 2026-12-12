import 'package:flutter/widgets.dart';

import 'app/app_bootstrap.dart';
import 'app/solnest_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final boot = await bootstrap();
  runApp(SolnestApp(controller: boot.controller, settings: boot.settings));
}
