# 019 — Move: silent focus timer (ROADMAP 4.3.7)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `018` is merged. Branch `feat/move-silent-focus` from `origin/main`.

## Purpose
A focus timer with no Pomodoro breaks, no reminders to take breaks, and no sounds. The user chooses a length and works until the end.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. A "Focus" screen with length choices: 15, 25, 45, 60 minutes, and a custom length (1 to 120 minutes).
2. Show only the remaining time and the task name (optional). No break prompts, no streaks, no "well done" pop-ups.
3. When time ends, show a plain "Time is up." line with "Done" and "Another round" buttons. No sound and no vibration.
4. Tests: the chosen length is used; custom length limits (1 to 120); the timer keeps running after leaving and returning (uses stored start time, as in 017).

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- Do not use the word "Pomodoro" anywhere in the code or UI.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: silent focus timer (4.3.7)". Body: changed files, test counts, what is not done.
