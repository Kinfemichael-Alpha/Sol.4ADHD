# 031 — Visual Timer: end-of-timer sound and vibration (ROADMAP 4.1.14, Visual Timer part)

## Identity
You are **Agent A**. You own `lib/mini_apps/visual_timer/**` and `test/mini_apps/visual_timer/**`.

## Start condition
Branch `feat/visual-timer-end-cue` from the latest `origin/main`.

## Purpose
When the Visual Timer reaches zero while the app is open, play a gentle vibration and the system sound. Both follow the Settings switches. Move already does this; copy the idea, do not import it.

## Reference (read, do not import)
- `lib/mini_apps/move/logic/move_end_cue.dart` and its test `test/mini_apps/move/logic/move_end_cue_test.dart`.
- Settings keys are public constants: `AppSettings.soundOffKey` and `AppSettings.vibrationOffKey` in `lib/core/settings/app_settings.dart`. Mini apps may import `core/`.

## Tasks
1. Add `lib/mini_apps/visual_timer/logic/timer_end_cue.dart` with the same behavior: refresh the store, vibrate unless vibration is off, play the system sound unless sound is off. Inject the two actions so tests can fake them.
2. Call it exactly once when the timer finishes in `timer_controller.dart`. It must not fire again on later ticks, on screen rebuilds, or when the timer is restored already finished after the app was closed.
3. Add the callback through the controller constructor, the same way Move did with `onGoalReached`. Wire it where the screen builds the controller.
4. Tests: plays both by default; respects each switch; fires once at zero; does not fire when restored already finished.

## Rules
- Every Dart and test file: 120 lines or fewer. If `timer_controller.dart` would pass the limit, move code into a new file first.
- All UI text English. No network, no analytics, no ads. Comments allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`, `flutter test`, CI green.

## PR
Title: "Visual Timer: end cue (4.1.14)". Body: files changed, test count, anything not done.
