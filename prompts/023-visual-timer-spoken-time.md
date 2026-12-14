# 023 — Move: spoken time labels for timers (ROADMAP 4.3.9, Move part)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `022` is merged. Branch `feat/move-spoken-time` from `origin/main`.

## Purpose
Show the remaining time in words as well as numbers, for example "about 5 minutes left", so the user does not need to read digits.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. Add a pure function `spokenRemaining(Duration left)` in `lib/mini_apps/move/logic/`:
   - over 60 minutes: "more than an hour left"
   - 31 to 60 minutes: "about 45 minutes left" (round to nearest 5 minutes)
   - 2 to 30 minutes: "about N minutes left" (round to nearest minute)
   - 1 minute: "1 minute left"
   - under 1 minute: "less than a minute left"
   - zero: "time is up"
2. Show the words under the numbers on the focus timer and the 2-minute timer screens.
3. Tests for every branch, including 0 and exactly 60 minutes.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: spoken time labels (4.3.9)". Body: changed files, test counts, what is not done.
