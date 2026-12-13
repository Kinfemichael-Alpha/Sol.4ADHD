# 021 — Move: sound and vibration at the end of a plank (ROADMAP 4.1.14, Move part)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `020` is merged. Branch `feat/move-end-cue` from `origin/main`.

## Purpose
When a plank or timed set ends, the user gets a gentle vibration and, if sound is on, a sound. Both follow the Settings choices.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Read first (do not change)
- `lib/core/settings/app_settings.dart` — `soundOn` and `vibrationOn` getters. Read them through `AppSettings` in the screen only if the Move screen already receives it. If it does not, stop and write in the PR body: "needs AppSettings passed to Move". Do not edit `lib/core/**` or `lib/app/**`.

## Tasks
1. At the end of a timed plank, call a cue function: vibrate for 300 ms, and play the system notification sound if sound is on.
2. Use `HapticFeedback.vibrate()` from `package:flutter/services.dart` for vibration. Use the same flags as Settings.
3. Do not add a sound package. If a custom sound is needed, stop and say so in the PR body.
4. Tests: the cue is called once at the end; the cue respects the off settings (use a fake cue in tests).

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
Title: "Move: end-of-plank cue (4.1.14)". Body: changed files, test counts, what is not done.
