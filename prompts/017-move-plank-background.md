# 017 — Move: plank timer in the background (ROADMAP 4.1.11)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start now. Branch `feat/move-plank-background` from `origin/main`.

## Purpose
When the user leaves the app during a plank, the timer must keep correct time and the screen must show the right value on return.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. Store the plank start time (from the clock), not a running counter. On resume, compute elapsed time from the stored start.
2. If the user leaves for more than 10 minutes, end the plank and show the time up to the last saved point. Say so on screen.
3. Refresh the screen on resume with `WidgetsBindingObserver`.
4. Tests: elapsed time after a simulated 30-second gap; 10-minute cutoff; start time survives a repository reload.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads, no camera.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI; fix every warning.
- `flutter test`
- CI green.

## PR
Title: "Move: plank timer survives leaving the app (4.1.11)". Body: changed files, test counts, what is not done.
