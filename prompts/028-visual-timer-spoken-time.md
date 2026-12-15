# 028 — Visual Timer: spoken time labels (ROADMAP 4.3.9, Visual Timer part)

## Identity
You are **Agent A**. Ownership of `lib/mini_apps/visual_timer/**` and `test/mini_apps/visual_timer/**` moved to you (Agent C is retired).

## Start condition
Start after `026` is merged. Branch from the latest `origin/main`.

## Purpose
Show the remaining time in words as well as numbers.

## Files you may change
- `lib/mini_apps/visual_timer/**`
- `test/mini_apps/visual_timer/**`

## Tasks
1. Reuse the pure function from Move: copy it into `lib/mini_apps/visual_timer/logic/spoken_remaining.dart`. Do NOT import from `move/` (mini apps never import each other). Same wording rules: "more than an hour left", "about N minutes left", "1 minute left", "less than a minute left", "time is up".
2. Show the words under the numbers on the Visual Timer screen.
3. Tests for every branch, including 0 and exactly 60 minutes.

## Rules
- Every Dart and test file: 120 lines or fewer.
- All UI text English. No AI, no network, no analytics, no ads. Comments allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`, `flutter test`, CI green.

## PR
Title: "Visual Timer: spoken time labels (4.3.9)". Body: files changed, test counts.
