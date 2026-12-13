# 018 — Reset: guided breathing

## Identity
You are **Agent E**. You work only on the Reset files.

## Start condition
Start after `017-waitlist` is merged. Create branch `feat/reset-breathing` from `origin/main`.

## Purpose
Add a short, offline box-breathing session to the existing Reset mini app for moments of overwhelm.

## Files you may change
- `lib/mini_apps/reset/**`
- `test/mini_apps/reset/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
The existing `resetMiniApp` gains an optional "Breathe" entry point. Keep the current emotional check-in working exactly as before.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Breathing model** (`data/breathing_pattern.dart`): phases `inhale 4s`, `hold 4s`, `exhale 4s`, `hold 4s`; optional cycle count (3-10, default 4). Pure data, no Flutter.
2. **Logic** (`logic/breathing_controller.dart`):
   - `phaseAt(elapsed)` returns the phase and seconds left in it;
   - `cycleAt(elapsed)` returns the cycle number;
   - `totalDuration` and `remaining(elapsed)`;
   - `isFinished(elapsed)`;
   - injectable `clock` for any time-based helpers; no direct `DateTime.now()`.
3. **UI** (`ui/screens/breathing_screen.dart` and widgets): a soft animated-in-size circle driven by `AnimationController`, phase label, cycle counter, Start / Pause / Stop, reduce-motion fallback that shows only text.
4. **Navigation**: add a "Breathe" action to the existing Reset screen without removing any current feature.
5. **Tests** (`test/mini_apps/reset/`): phase boundaries at 4/8/12/16s, cycle advance, total duration for 4 cycles, finish at the end, existing reset tests still pass.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
