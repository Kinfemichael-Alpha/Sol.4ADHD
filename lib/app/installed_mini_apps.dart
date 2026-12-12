import '../core/mini_app/mini_app.dart';
import '../mini_apps/bills/bills_mini_app.dart';
import '../mini_apps/body_doubling/body_doubling_mini_app.dart';
import '../mini_apps/brain_dump/brain_dump_mini_app.dart';
import '../mini_apps/first_step/first_step_mini_app.dart';
import '../mini_apps/focus_session/focus_session_mini_app.dart';
import '../mini_apps/habits/habits_mini_app.dart';
import '../mini_apps/move/move_mini_app.dart';
import '../mini_apps/reminders/reminders_mini_app.dart';
import '../mini_apps/reset/reset_mini_app.dart';
import '../mini_apps/today/things/things_mini_app.dart';
import '../mini_apps/visual_timer/visual_timer_mini_app.dart';
import '../mini_apps/wins/wins_mini_app.dart';

List<MiniApp> buildMiniApps() => [
      firstStepMiniApp,
      visualTimerMiniApp,
      brainDumpMiniApp,
      remindersMiniApp,
      habitsMiniApp,
      moveMiniApp,
      winsMiniApp,
      focusSessionMiniApp,
      bodyDoublingMiniApp,
      todayThingsMiniApp,
      billsMiniApp,
      resetMiniApp,
    ];
