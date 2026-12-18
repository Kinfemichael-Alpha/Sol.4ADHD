# 032 — Accessibility pass for the new Move screens

## Identity
You are **Agent A**. You do the same kind of pass you did for Wins in `026`, now for Move. You own `lib/mini_apps/move/ui/**` and `test/mini_apps/move/ui/**` for this step only. Claude changed Move logic recently; do not edit `lib/mini_apps/move/logic/**` or `data/**`.

## Start condition
Start after `031` is open. Branch `feat/move-accessibility` from the latest `origin/main`.

## Screens to check
Move session body, Just 2 minutes, Focus, Work together (setup and timeline), How to do it (form tips), Camera counter.

## Tasks
1. Every button, chip and icon has a clear TalkBack label. The Work together checkpoints must read as, for example, "15 minutes, Halfway, not yet reached" or "15 minutes, Halfway, ticked".
2. The big clock numbers and the spoken time under them: make the spoken words the TalkBack label and exclude the digits from the semantics tree so they are not read twice.
3. Large font: with text scale 2.0 on a 360x640 phone, no overflow on any of the screens above. Add widget tests that pump each screen at scale 2.0 and expect no exceptions.
4. Touch targets are at least 48x48 dp.
5. Colors: use only theme colors from `lib/core/theme/colors.dart`. Do not add colors.

## Rules
- Every Dart and test file: 120 lines or fewer.
- If a fix needs a change in `logic/` or `data/`, do not make it. Write it in the PR body.
- All UI text English. No network, no analytics, no ads. Comments allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`, `flutter test`, CI green.

## PR
Title: "Move: accessibility pass". Body: what changed per screen, tests added, anything blocked.
