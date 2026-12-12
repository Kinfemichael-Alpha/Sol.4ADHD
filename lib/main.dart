import 'package:flutter/widgets.dart';

import 'app/solnest_app.dart';
import 'app/app_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = await bootstrap();
  runApp(SolnestApp(controller: controller));
}
