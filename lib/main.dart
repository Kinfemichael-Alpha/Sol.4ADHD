import 'package:flutter/widgets.dart';

import 'app/app_bootstrap.dart';
import 'app/solnest_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final deps = await bootstrap();
  runApp(SolnestApp(controller: deps.controller, settings: deps.settings));
}
