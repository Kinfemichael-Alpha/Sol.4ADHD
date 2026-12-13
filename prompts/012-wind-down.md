# 012 — Wind Down mini app

## Identity
You are **Agent E**. You work only on the Wind Down files.

## Start condition
Start after `011-routines` is merged. Create branch `feat/wind-down` from `origin/main`.

## Purpose
A calm bedtime checklist and a gentle countdown to "lights out", with no streak pressure.

## Files you may change
- `lib/mini_apps/wind_down/**` (new)
- `test/mini_apps/wind_down/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `windDownMiniApp` in `lib/mini_apps/wind_down/wind_down_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.calm`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- No punishment copy. Missing a night never shows a broken streak.
- Comments are allowed.

## Tasks
1. **Model** (`data/wind_down_check.dart`): three fixed steps (screen off, teeth, lights out) plus optional free-text note; `day` date-only. JSON encode/decode.
2. **Repository** (`data/wind_down_repository.dart`): load and save under `winddown.items` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/wind_down_controller.dart`):
   - `targetBedtime(DateTime now)` returns the next local bedtime (default 22:30, adjustable 20:00-02:00);
   - `remaining(now)` returns a countdown or zero after bedtime;
   - toggle a step done for today;
   - `last7Nights()` returns date-only days with a done flag;
   - everything takes `clock` through the constructor.
4. **UI** (`ui/screens/wind_down_screen.dart` and widgets): countdown at the top, three large checkboxes, note field, last 7 nights as simple dots. Text is soft and non-judgmental.
5. **Tests** (`test/mini_apps/wind_down/`): bedtime rolls to tomorrow after it passes, countdown never negative, toggles persist, 7-night view includes empty nights, JSON round trip.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
