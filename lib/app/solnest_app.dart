import 'package:material_ui/material_ui.dart';

import '../core/mini_app/app_scope.dart';
import '../core/mini_app/handoff_inbox.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/theme/dark_theme.dart';
import '../core/theme/light_theme.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import 'routes.dart';

class SolnestApp extends StatelessWidget {
  SolnestApp({super.key, required this.controller});

  final NestController controller;
  final HandoffInbox _inbox = HandoffInbox();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Solnest',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      builder: (context, child) => AppScope(
        store: controller.store,
        inbox: _inbox,
        openMiniApp: (ctx, id) {
          final app = controller.registry.byId(id);
          if (app != null) openMiniApp(ctx, app);
        },
        child: child!,
      ),
      home: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (!controller.onboarded) {
            return WelcomeScreen(controller: controller);
          }
          return HomeScreen(
            controller: controller,
            onOpenLibrary: () => openLibrary(context, controller),
            onOpenMiniApp: (app) => openMiniApp(context, app),
          );
        },
      ),
    );
  }
}
