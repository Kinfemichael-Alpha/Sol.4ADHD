# 015 — Habits: restart without shame (ROADMAP 4.3.3)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start after `014` is merged. Branch `feat/habits-restart` from `origin/main`.

## Purpose
When a streak has ended, show a calm "Start today" screen. There is no penalty, no counting of failures, and no pressure.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Tasks
1. When a habit's current streak is 0 and it has a best streak above 0, the habit card shows a "Start today" button (this builds on 4.1.8).
2. Tapping it opens a short screen: one line of text ("Every day is a new start."), the habit name, and the "tiny" version of the habit as the first step. Button: "Do the tiny step". Tapping it marks today done and shows the undo snackbar.
3. The screen never shows a count of missed days.
4. Tests: the button appears only when the best streak is above 0 and the current streak is 0; tapping marks today done; no missed-day count is shown.

## Rules
- Every Dart file: 120 lines or fewer, including tests.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Habits: restart without shame (4.3.3)". Body: changed files, test counts, what is not done.
