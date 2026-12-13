# 016 — Time Anchor mini app

## Identity
You are **Agent E**. You work only on the Time Anchor files.

## Start condition
Start after `015-chore-sprint` is merged. Create branch `feat/time-anchor` from `origin/main`.

## Purpose
Fight time blindness: keep the next fixed event on screen with a live countdown and a "leave by" time.

## Files you may change
- `lib/mini_apps/time_anchor/**` (new)
- `test/mini_apps/time_anchor/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `timeAnchorMiniApp` in `lib/mini_apps/time_anchor/time_anchor_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.time`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Model** (`data/anchor.dart`): `id`, `title` (max 80), `start` (DateTime), `travelMinutes` (0-180), `bufferMinutes` (0-60). JSON encode/decode.
2. **Repository** (`data/anchor_repository.dart`): load and save under `anchor.items` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/time_anchor_controller.dart`):
   - `nextEvent(now)` returns the next anchor starting after `now`, or null;
   - `leaveBy(anchor)` returns `start - travel - buffer`;
   - `countdown(now)` returns the duration until `start`, clamped at zero;
   - `isPast(anchor, now)`;
   - add, edit, delete; reject missing title and negative durations with a clear result.
4. **UI** (`ui/screens/time_anchor_screen.dart` and widgets): the next event card with countdown and "leave by", a list of upcoming events, edit and delete, and an add sheet.
5. **Tests** (`test/mini_apps/time_anchor/`): next-event ordering, leave-by math, countdown clamp, past events excluded, validation, persistence.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
