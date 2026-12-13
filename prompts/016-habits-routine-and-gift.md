# 016 — Habits: routine builder and gift a day (ROADMAP 4.3.10, 4.3.17)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start after `015` is merged. Two PRs, one after the other, each from `origin/main`:
1. Branch `feat/habits-routine` for 4.3.10.
2. Branch `feat/habits-gift-day` for 4.3.17, only after the routine PR is merged.

## Part 1 — Routine builder (4.3.10)
Purpose: a morning or evening checklist of steps, in a fixed order.
- A routine has a name ("Morning" or "Evening", or the user's name), and an ordered list of steps (text, max 60 characters each, max 12 steps).
- A routine screen shows the steps as a checklist. Ticking a step saves it for today. The routine is done when all steps are ticked.
- Add, reorder (up/down buttons, not drag only), and delete steps.
- Store under the key `habits.routines` through `KeyValueStore`. Old data is not affected.
- Tests: add, reorder, tick, done when all ticked, limits (12 steps, 60 characters), persistence.

## Part 2 — Gift a day (4.3.17)
Purpose: on a day with no activity, the user can take one free rest day that does not break the streak. This is like the existing weekly freeze, but for any day with nothing done.
- Rule: a "rest" day counts as done for the streak. Use at most one rest day per week (same limit as freeze).
- Show "Take a rest day" on an empty day in the past 2 days only.
- Tests: rest day keeps the streak; second rest day in the same week is rejected; rest day shows neutral marker, not "missed".

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Rules
- Every Dart file (and test file): 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass, for each PR)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
One PR per part, titles: "Habits: routine builder (4.3.10)" and "Habits: gift a day (4.3.17)". Body: changed files, test counts, what is not done.
