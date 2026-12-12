# 010 — Wins: daily wins journal

## Identity
You are **Agent C**. You work only on the Wins files. Do not touch any other folder.

## Start condition
Start now. Create branch `feat/wins-journal` from `origin/main`.

## Purpose
A small offline journal where the user writes up to three small wins per day, and can look back at recent days. It builds self-trust for people who struggle with discipline.

## Files you may change
- `lib/mini_apps/wins/**` (new)
- `test/mini_apps/wins/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- `lib/mini_apps/habits/**`, `lib/mini_apps/move/**`, `lib/mini_apps/reminders/**`, `lib/mini_apps/brain_dump/**`, `lib/mini_apps/first_step/**`, `lib/mini_apps/visual_timer/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`. Claude registers your app after review.

## Deliverable
Expose the app as a top-level final value `winsMiniApp` in `lib/mini_apps/wins/wins_mini_app.dart`, same shape as `habitsMiniApp`. Use the `MiniAppCategory.remember` category.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only. Do not import other mini apps.
- Comments are allowed.

## Tasks
1. **Model** (`data/win.dart`): id, text (max 200 characters, trimmed, not empty), day (date only). Encode and decode as JSON, same pattern as `reminder.dart`.
2. **Repository** (`data/win_repository.dart`): load and save under the key `wins.items` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/wins_controller.dart`): add a win for today; a day can hold at most 3 wins (reject the fourth with a clear result, not an exception); delete a win; list wins grouped by day, newest first; list the last 7 days including empty days.
4. **UI** (`ui/screens/wins_screen.dart` and widgets): a text field and "Add win" button (disabled when the day is full), today's wins with delete, and a "Last 7 days" list below. Refresh on app resume (`WidgetsBindingObserver`), the same way the Reminders screen does.
5. **Tests** (`test/mini_apps/wins/`): add, reject empty text, reject the fourth win for a day, delete, grouping order, 7-day list includes empty days, data persists after reload, and the 200-character limit.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — **warnings also fail CI**, so fix every warning, not only errors.
- `flutter test`
- CI green on the PR.

## Deliverable
Open PR titled "Wins: daily wins journal". The PR body lists changed files, test count, and anything not verified.
