# 013 — Weekly Review mini app

## Identity
You are **Agent E**. You work only on the Weekly Review files.

## Start condition
Start after `012-wind-down` is merged. Create branch `feat/weekly-review` from `origin/main`.

## Purpose
A five-minute guided review so progress is visible and next week gets one concrete change.

## Files you may change
- `lib/mini_apps/weekly_review/**` (new)
- `test/mini_apps/weekly_review/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `weeklyReviewMiniApp` in `lib/mini_apps/weekly_review/weekly_review_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.calm`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Model** (`data/weekly_review.dart`): `weekStart` (date-only Monday), `bestWin` (max 200), `hardPart` (max 300), `oneChange` (max 200). JSON encode/decode.
2. **Repository** (`data/weekly_review_repository.dart`): load and save under `review.log` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/weekly_review_controller.dart`):
   - `weekStart(DateTime now)` returns the local Monday date-only;
   - `saveToday(...)` creates or replaces this week's review (one per week);
   - `recent(limit)` returns past reviews newest first;
   - rejects all-empty input with a clear result (no exception);
   - injected `clock`.
4. **UI** (`ui/screens/weekly_review_screen.dart` and widgets): three short prompts, a Save button, a short list of past weeks, and an empty state that is encouraging.
5. **Tests** (`test/mini_apps/weekly_review/`): one review per week replaces the old one, empty input rejected, ordering newest first, persistence, week-start calculation for a Sunday.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
