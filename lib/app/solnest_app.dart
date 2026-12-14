import 'package:material_ui/material_ui.dart';

import '../core/mini_app/app_scope.dart';
import '../core/mini_app/handoff_inbox.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/settings/app_settings.dart';
import '../core/theme/dark_theme.dart';
import '../core/theme/light_theme.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/settings/settings_screen.dart';
import 'routes.dart';
import 'weekly_review/weekly_review_screen.dart';

class SolnestApp extends StatelessWidget {
  SolnestApp({super.key, required this.controller, required this.settings});

  final NestController controller;
  final AppSettings settings;
  final HandoffInbox _inbox = HandoffInbox();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        title: 'Solnest',
        debugShowCheckedModeBanner: false,
        theme: buildLightTheme(),
        darkTheme: buildDarkTheme(),
        themeMode: settings.themeMode,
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
              onOpenReview: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => WeeklyReviewScreen(store: controller.store)),
              ),
              onOpenSettings: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => SettingsScreen(settings: settings, store: controller.store)),
              ),
            );
          },
        ),
      ),
    );
  }
}
