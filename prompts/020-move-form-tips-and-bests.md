# 020 — Move: form tips and personal bests (ROADMAP 4.3.15, 4.3.16)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `019` is merged. Two PRs, one after the other, each from `origin/main`:
1. Branch `feat/move-form-tips` for 4.3.15.
2. Branch `feat/move-personal-bests` for 4.3.16, after the first is merged.

## Part 1 — Form tips (4.3.15)
Purpose: short, offline guidance on how to do a push-up well. No judgement of the user.
- A "How to do it" screen with 4 to 5 short steps in plain English (hands under shoulders, body in a straight line, lower until elbows are about 90 degrees, push back up). Text only; no images in this PR.
- Link from the Move setup screen.
- Do not say the user is doing it wrong. Do not give medical advice.
- Tests: the tips list has 4 to 5 items and each item is under 120 characters.

## Part 2 — Personal bests (4.3.16)
Purpose: the user's own best count per exercise, shown next to today's count. No comparison with other people.
- Store the best count per exercise (push-up, plank seconds) under `move.bests`. Update when a session beats it.
- Show "Your best: N" on the setup screen. Never show "rank", "average of others" or any comparison.
- Tests: best updates only when beaten; old data loads; plank and push-up stored separately.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Logic takes a clock where needed; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass, for each PR)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Titles: "Move: form tips (4.3.15)" and "Move: personal bests (4.3.16)". Body: changed files, test counts, what is not done.
