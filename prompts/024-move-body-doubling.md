# 024 — Move: body doubling timeline (ROADMAP 4.3.8)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `023` is merged. Branch `feat/move-body-doubling` from `origin/main`.

## Important limit
Do NOT add audio files or packages. Sound assets are added by Claude later. This PR is the timeline and screen only; it works with no sound.

## Purpose
Body doubling: a simple timeline that shows the user is not alone while they work. No other people, no chat, no network. It shows a steady timeline of checkpoints.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. A "Work together" screen: the user picks a task name and a length (25 or 45 minutes).
2. Show a horizontal timeline of checkpoints every 5 minutes, each with a short line the user can tick: "Still on it?", "Halfway", "Almost there", "Done".
3. Ticking a checkpoint is optional. No score, no penalty for skipping.
4. Logic: checkpoint times from a pure function that takes the length. Tests for 25 and 45 minutes.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads. Do not claim the app is a person or a service.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: body doubling timeline (4.3.8)". Body: changed files, test counts, what Claude must add later (audio).
