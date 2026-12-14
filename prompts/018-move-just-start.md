# 018 — Move: "just start" 2-minute timer (ROADMAP 4.3.1)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `017` is merged. Branch `feat/move-just-start` from `origin/main`.

## Purpose
For people who find starting hard: any task can be started with a 2-minute timer. The user may stop at any time, and stopping is always allowed and never shown as failure.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. Add a "Just 2 minutes" screen: a text field for the task name (max 100 characters, optional), and a "Start 2 minutes" button.
2. A large, simple countdown from 2:00. Button "I'm done" and button "Stop for now". Both are equal in size and style.
3. When the 2 minutes end, show "That was 2 minutes. Keep going or stop?" with "Keep going" (adds 2 minutes) and "Stop". No sound in this task (sound is a later task).
4. Logic: a pure timer model that takes a clock. Tests: 2 minutes count down, "keep going" adds 2 minutes, stop works at any time, leaving and returning keeps time.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: just start 2-minute timer (4.3.1)". Body: changed files, test counts, what is not done.
