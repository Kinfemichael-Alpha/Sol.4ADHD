import 'package:material_ui/material_ui.dart';

import '../core/mini_app/app_scope.dart';
import '../core/mini_app/handoff_inbox.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/settings/app_settings.dart';
import '../core/share/shared_text_source.dart';
import '../core/widget/home_widget_sink.dart';
import '../core/theme/dark_theme.dart';
import '../core/theme/spacing.dart';
import '../core/theme/light_theme.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/settings/settings_screen.dart';
import 'home_card/just_start_card.dart';
import 'home_card/small_step_card.dart';
import 'home_card/today_wins_line.dart';
import 'home_widget/widget_sync_listener.dart';
import 'routes.dart';
import 'share/share_listener.dart';
import 'share/shared_thought.dart';
import 'weekly_review/weekly_review_screen.dart';

class SolnestApp extends StatelessWidget {
  SolnestApp({
    super.key,
    required this.controller,
    required this.settings,
    SharedTextSource? shareSource,
    HomeWidgetSink? widgetSink,
  })  : shareSource = shareSource ?? ChannelSharedTextSource(),
        widgetSink = widgetSink ?? ChannelHomeWidgetSink();

  final NestController controller;
  final AppSettings settings;
  final SharedTextSource shareSource;
  final HomeWidgetSink widgetSink;
  final HandoffInbox _inbox = HandoffInbox();
  final _navigatorKey = GlobalKey<NavigatorState>();

  Widget? _smallStepCard(BuildContext context, NestController controller) {
    final app = controller.registry.byId('first_step');
    if (app == null || !controller.isInstalled('first_step')) return null;
    return SmallStepCard(
      store: controller.store,
      onOpen: () => openMiniApp(context, app),
    );
  }

  Widget? _todayCard(BuildContext context, NestController controller) {
    final step = _smallStepCard(context, controller);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TodayWinsLine(store: controller.store),
        if (step != null) ...[step, const SizedBox(height: Spacing.md)],
        const JustStartCard(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        title: 'Solnest',
        navigatorKey: _navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: buildLightTheme(),
        darkTheme: buildDarkTheme(),
        themeMode: settings.themeMode,
        builder: (context, child) => AppScope(
          store: controller.store,
          inbox: _inbox,
          parkThought: (text) => saveSharedThought(controller.store, text),
          openMiniApp: (ctx, id) {
            final app = controller.registry.byId(id);
            if (app != null) openMiniApp(ctx, app);
          },
          child: ShareListener(
            controller: controller,
            source: shareSource,
            navigatorKey: _navigatorKey,
            child: WidgetSyncListener(
              store: controller.store,
              sink: widgetSink,
              child: child!,
            ),
          ),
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
              todayCard: _todayCard(context, controller),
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
