# 029 — End-to-end tests for the main flow (ROADMAP 4.2.6)

## Identity
You are **Agent A**. This step only adds test files. You do not change anything in `lib/`.

## Start condition
Start after `028` is open or merged. Branch `test/main-flow` from the latest `origin/main`.

## Purpose
Prove with widget tests that the main user flow works: welcome, home, add a mini app, use it, and see the result. Read `test/app_flow_test.dart` first and reuse its setup (MemoryStore, view size, scope).

## Files you may change
- `test/flows/**` (new folder, new files only)
- Do not edit existing tests. Do not touch `lib/`.

## Tests to add (one file each, 120 lines or fewer)
1. `test/flows/brain_dump_flow_test.dart` — install Brain Dump from the Library, open it, type a note, save, see it in the list, delete it and use Undo.
2. `test/flows/reminders_flow_test.dart` — open Reminders, add a reminder with the fake scheduler in `test/support/fake_scheduler.dart`, see it listed, mark Done, see it leave the active list.
3. `test/flows/wins_habits_flow_test.dart` — add a win and a habit, mark the habit done, open Weekly review from the home header and see both counted.
4. `test/flows/backup_flow_test.dart` — export from Settings → Backup and import the same text into an empty store; the mini apps list matches.

## Rules
- If a flow cannot be tested without changing `lib/`, do not change `lib/`. Write what is missing in the PR comment.
- Use `pumpAndSettle` carefully; there are no animations, so `pump()` is enough after taps.
- Set the test view to a phone size so nothing overflows.
- All text finders use the exact English UI text.
- Never use `DateTime.now()` where a clock can be passed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`, `flutter test`, CI green.

## PR
Title: "Tests: end-to-end main flows (4.2.6)". Body: tests added, flows not covered and why.
