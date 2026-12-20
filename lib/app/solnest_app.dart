import 'package:material_ui/material_ui.dart';

import '../core/mini_app/app_scope.dart';
import '../core/mini_app/handoff_inbox.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/quick_actions/quick_action_source.dart';
import '../core/settings/app_settings.dart';
import '../core/share/shared_text_source.dart';
import '../core/speech/channel_speech_sink.dart';
import '../core/speech/on_device_speaker.dart';
import '../core/speech/speech_sink.dart';
import '../core/widget/home_widget_sink.dart';
import '../core/theme/dark_theme.dart';
import '../core/theme/light_theme.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/settings/settings_screen.dart';
import 'app_bindings.dart';
import 'home_card/small_step_card.dart';
import 'home_card/today_wins_line.dart';
import 'routes.dart';
import 'weekly_review/weekly_review_screen.dart';

class SolnestApp extends StatelessWidget {
  SolnestApp({
    super.key,
    required this.controller,
    required this.settings,
    SharedTextSource? shareSource,
    HomeWidgetSink? widgetSink,
    QuickActionSource? quickActionSource,
    SpeechSink? speechSink,
  })  : shareSource = shareSource ?? ChannelSharedTextSource(),
        widgetSink = widgetSink ?? ChannelHomeWidgetSink(),
        _quickActionSource = quickActionSource ?? ChannelQuickActionSource(),
        _speaker = OnDeviceSpeaker(speechSink ?? ChannelSpeechSink());

  final NestController controller;
  final AppSettings settings;
  final SharedTextSource shareSource;
  final HomeWidgetSink widgetSink;
  final QuickActionSource _quickActionSource;
  final OnDeviceSpeaker _speaker;
  final HandoffInbox _inbox = HandoffInbox();
  final _navigatorKey = GlobalKey<NavigatorState>();

  Widget? _smallStepCard(BuildContext context, NestController controller) {
    final app = controller.registry.byId('first_step');
    if (app == null || !controller.isInstalled('first_step')) return null;
    return SmallStepCard(
      store: controller.store,
      onOpen: () => openMiniApp(context, app),
      readAloud: settings.readAloud,
      onRead: (text) => _speaker.read(text, enabled: settings.readAloud),
    );
  }

  Widget? _todayCard(BuildContext context, NestController controller) {
    final step = _smallStepCard(context, controller);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [TodayWinsLine(store: controller.store), if (step != null) step],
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
          openMiniApp: (ctx, id) {
            final app = controller.registry.byId(id);
            if (app != null) openMiniApp(ctx, app);
          },
          child: AppBindings(
            controller: controller,
            shareSource: shareSource,
            quickActionSource: _quickActionSource,
            widgetSink: widgetSink,
            navigatorKey: _navigatorKey,
            child: child!,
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
