# 012 — Habits: kind streak (ROADMAP 4.1.8, 4.1.9)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start after `011` is merged. Branch `feat/habits-streak-kind` from `origin/main`.

## Purpose
A broken streak must never feel like failure. Show the best streak, and a gentle restart message. Replace the red "missed" mark with a neutral "skipped" mark.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Tasks
1. Track the best streak (longest ever) per habit. Store it with the habit data; old data without it must still load (default 0 or the current streak).
2. On the habit card, when the streak is 0 after a break, show: "Best streak: N" and the button "Start again today". Do not show words like "failed", "broke", "missed" or "lost".
3. Replace any red or "missed" marker for a day with a neutral grey "skipped" marker. Use the text "skipped" in the legend or tooltip.
4. Tests: best streak updates; old data loads; the skipped marker is used for missed days; no text contains "missed" or "failed" in the UI strings.

## Rules
- Every Dart file (and test file): 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- Use colors from `core/theme` tokens only, no new hex colors in widgets.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Habits: kind streaks (4.1.8, 4.1.9)". Body: changed files, test counts, what is not done.
