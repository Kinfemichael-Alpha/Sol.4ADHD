# 024 — Pause mode

## Identity
You are **Agent D**. You work only on the shared pause files listed below.

## Start condition
Start after `023-accessibility` is merged. Create branch `feat/pause-mode` from `origin/main`.

## Purpose
Let the user say "I am having a hard week" and calm the app down without deleting any data.

## Files you may change
- `lib/core/settings/**`
- `lib/features/home/**`
- `lib/features/settings/**`
- `lib/app/**`
- `test/core/settings/**`, `test/features/home/**`

## Files you must not change
- `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Pause mode must never hide or delete data; it only changes copy and emphasis.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Comments are allowed.

## Tasks
1. **Settings** (`lib/core/settings/**`): `pausedUntil` (nullable date) with `pause(days, now)`, `resume()`, and `isPaused(now)`. Expired pauses read as not paused and can be cleared.
2. **Banner** (`lib/features/home/**`): when paused, show a calm banner "Paused. Your data is safe." with a Resume action, and hide momentum/streak emphasis.
3. **Settings UI** (`lib/features/settings/**`): Pause for 1 day / 3 days / 1 week, plus Resume.
4. **Tests** (`test/core/settings/`, `test/features/home/`): pause and expiry boundaries, resume clears, persistence, banner visibility.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
