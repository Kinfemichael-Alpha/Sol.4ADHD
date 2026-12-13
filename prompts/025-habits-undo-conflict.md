# 025 — Habits: resolve the conflict in PR #27 (Habits undo)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start now. Work on the existing branch `feat/habits-undo` (PR #27). Do not create a new branch.

## Purpose
PR #27 (`011` Habits undo) cannot merge because `main` changed. Merge `main` into your branch and fix the conflict.

## Steps
1. `git fetch origin main` and `git checkout feat/habits-undo`.
2. `git merge origin/main`. Use a normal merge commit. Do NOT rebase and do NOT force-push. Pushes must be fast-forward only.
3. Conflict in `lib/mini_apps/habits/logic/habits_controller.dart` (import lines): keep BOTH imports, `import 'streak_stats.dart';` and `import 'habit_log_rules.dart';`. Remove every `<<<<<<<`, `=======` and `>>>>>>>` line.
4. Check the file for duplicate definitions. The day helper is `dayOf` in `habit_log_rules.dart`. Use `dayOf` everywhere. Do not define a second one.
5. Check other files for conflict markers: `grep -rn "<<<<<<<\|>>>>>>>" lib test` must print nothing.
6. Commit with message "Merge main into habits undo branch". Push normally.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Rules
- Every Dart and test file: 120 lines or fewer.
- No force push. No `git reset --hard` on pushed commits.
- All UI text English. No AI, no network, no analytics, no ads.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green on PR #27.

## Report (in the PR comment)
- Conflicts found and how each was resolved.
- Test count before and after.
- If anything fails, say which check and the exact error.
