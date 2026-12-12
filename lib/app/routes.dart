import 'package:material_ui/material_ui.dart';

import '../core/mini_app/mini_app.dart';
import '../core/mini_app/nest_controller.dart';
import '../features/library/library_screen.dart';

void openLibrary(BuildContext context, NestController controller) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => LibraryScreen(controller: controller)),
  );
}

void openMiniApp(BuildContext context, MiniApp app) {
  Navigator.of(context).push(MaterialPageRoute<void>(builder: app.builder));
}
