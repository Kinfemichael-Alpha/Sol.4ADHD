# 027 — Move: store the date with each session (needed for Weekly review)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `024` is merged (Agent B's queue). Branch `feat/move-history-dates` from `origin/main`.

## Purpose
The Weekly review needs to know when each Move session happened. Today `move.history` stores only counts (a list of ints) with no date.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. Add a `MoveSession` value type with `count` and `day` (date only), with `encode()` and `decode()` that accept the old format too. Old entries are read as a session dated today-minus-nothing: use the epoch date `DateTime(1970)` so they never count in a week.
2. Store new sessions under the same key `move.history` as JSON text per entry. Keep the old int entries readable.
3. Add `Future<List<MoveSession>> loadSessions()` on `MoveRepository`. Keep the existing `load()` working.
4. Tests: old format loads; new format round-trips; old entries are dated 1970; saving a session keeps the date of today.

## Do not change
- The key name `move.history`. The Weekly review reads it through its own code later.
- Anything outside `lib/mini_apps/move/**` and `test/mini_apps/move/**`.

## Rules
- Every Dart and test file: 120 lines or fewer.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text English. No AI, no network, no analytics, no ads, no camera changes.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: store the date with each session (for Weekly review)". Body: changed files, test counts, anything not done.
