# 006 — H1 Habits review fixes

## Identity
You are **Agent A**. You work only on the Habits files listed below. Do not touch any other folder.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`, `lib/mini_apps/move/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`
- `prompts/**`, `.github/**`, `android/**`

## Branch
Work on the existing branch `feat/h1-habits` (PR #7). Do not open a new PR. Push your commits to that branch.

## Tasks
1. **Refresh after resume.** In `lib/mini_apps/habits/ui/screens/habits_screen.dart`, add `WidgetsBindingObserver`. When the app state becomes `resumed`, call `controller.load()`. Remove the observer in `dispose`.
2. **Refresh the log on load.** In `lib/mini_apps/habits/data/habit_repository.dart`, call `await _store.refresh();` at the start of `loadLog()`, the same way `loadItems()` does.
3. **Remove duplication.** In `lib/mini_apps/habits/logic/habits_controller.dart`, `addHabit` only forwards to `add`. Replace every call to `addHabit` with `add`, then delete `addHabit`. Move `_newId` next to the other private helpers.
4. **Add tests** in `test/mini_apps/habits/habits_test.dart`:
   - A missed day with no freeze resets the streak to 0.
   - A freeze used in one week can be used again in the next week (test the Monday boundary).
   - A "tiny" entry counts toward the streak.
   - Calling `markDone` twice on the same day leaves exactly one log entry.
   - All dates come from the `clock` parameter; no real `DateTime.now()` in tests.
5. **English only.** Check that every user-visible string in `lib/mini_apps/habits` is English.

## Do not
- Start H2 or any other step.
- Add AI, network, analytics, or ads.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test` — test count must be at least the current count, plus the new tests.
- CI green on PR #7.

## Report (in English)
- Changed files.
- Test count before and after.
