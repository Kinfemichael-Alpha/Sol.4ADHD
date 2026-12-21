import '../core/mini_app/mini_app.dart';
import '../mini_apps/brain_dump/brain_dump_mini_app.dart';
import '../mini_apps/first_step/first_step_mini_app.dart';
import '../mini_apps/habits/habits_mini_app.dart';
import '../mini_apps/move/move_mini_app.dart';
import '../mini_apps/reminders/reminders_mini_app.dart';
import '../mini_apps/visual_timer/visual_timer_mini_app.dart';
import '../mini_apps/wins/wins_mini_app.dart';
import '../mini_apps/care/care_mini_app.dart';
import '../mini_apps/bills/bills_mini_app.dart';
import '../mini_apps/did_i_do_it/did_i_do_it_mini_app.dart';
import '../mini_apps/steady/steady_mini_app.dart';
import '../mini_apps/rhythm/rhythm_mini_app.dart';
import '../mini_apps/focus/focus_mini_app.dart';
import '../mini_apps/decision/decision_mini_app.dart';
import '../mini_apps/launch_pads/launch_pads_mini_app.dart';

List<MiniApp> buildMiniApps() => [
      firstStepMiniApp,
      visualTimerMiniApp,
      brainDumpMiniApp,
      remindersMiniApp,
      habitsMiniApp,
      moveMiniApp,
      winsMiniApp,
      didIDoItMiniApp,
      careMiniApp,
      billsMiniApp,
      steadyMiniApp,
      rhythmMiniApp,
      focusMiniApp,
      decisionMiniApp,
      launchPadsMiniApp,
    ];
