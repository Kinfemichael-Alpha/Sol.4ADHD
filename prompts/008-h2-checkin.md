# 008 — H2: Daily check-in (morning and evening)

## Identity
You are **Agent A**. You work only on the Habits files. Do not touch any other folder.

## Start condition
Start only after PR #7 (`feat/h1-habits`) is merged into `main`. Then create branch `feat/h2-checkin` from `origin/main`. If PR #7 is not merged yet, stop and report.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`, `lib/mini_apps/move/**`, `lib/mini_apps/reminders/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`
- `prompts/**`, `.github/**`, `android/**`

## Rules
- Do not import the reminders mini app. Notifications are added later by the reviewer.
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Logic must take a `clock` function; no direct `DateTime.now()` in logic.

## Tasks
1. **Morning plan** (`logic/checkin_planner.dart`): pick up to 3 habits that are not yet done today. Pure function: input is the habit list, today's log, and the limit; output is the list.
2. **Evening review** (`logic/evening_review.dart`): for today, list each habit as done, tiny, freeze, or missed. Pure function.
3. **Check-in state** (`data/checkin_repository.dart`): store the date of the last morning and evening check-in under `habits.checkin` (use `KeyValueStore`). Only one of each per day.
4. **UI** (`ui/screens/checkin_screen.dart` and widgets): a "Morning" view showing the planned habits with Done / Tiny buttons, and an "Evening" view showing today's review with a short summary line. The screen opens the right view by time of day (before 12:00 = morning, otherwise evening), and the user can switch views.
5. **Entry point**: add a button "Check in" on the Habits screen that opens the check-in screen. This is a change inside `lib/mini_apps/habits/` only.
6. **Tests** (`test/mini_apps/habits/checkin_test.dart`): planner picks at most 3 and skips done habits; review shows all four statuses correctly; check-in is saved once per day.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Deliverable
Open PR titled `H2: Daily check-in`. The PR body lists changed files, test count before and after, and anything not verified.
