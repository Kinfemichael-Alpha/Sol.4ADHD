# 026 — Wins: accessibility pass (ROADMAP 4.1.15, Wins part)

## Identity
You are **Agent C**. You work only on the Wins files.

## Start condition
Start now. Branch `feat/wins-accessibility` from `origin/main`.

## Purpose
Make the Wins mini app usable with TalkBack, large text and touch.

## Files you may change
- `lib/mini_apps/wins/**`
- `test/mini_apps/wins/**`

## Do not change
Everything else, including `lib/core/**`, `lib/app/**`, `pubspec.yaml`, `ROADMAP.md`, `prompts/**`.

## Tasks
1. Every icon button has a `tooltip`. Every text field has a `labelText` or `hintText`.
2. Every tappable control is at least 48 x 48 dp (use `minimumSize` on buttons or wrap with `SizedBox`).
3. Add `Semantics(label: ...)` to the day summary card so TalkBack reads the day and the number of wins in one sentence, for example "Tuesday, 2 wins".
4. Text must not be cut off at large font size: no fixed `height` on text containers; use `Flexible` or `Expanded` inside rows. Do not clamp the text scale.
5. Tests: a widget test that the win input has a label; a widget test that the summary has a semantic label. Use `tester.getSemantics` or `find.bySemanticsLabel`.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- Colors only from `core/theme/colors.dart` tokens.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Wins: accessibility pass (4.1.15)". Body: changed files, test counts, anything you could not check.
