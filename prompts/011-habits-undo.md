# 011 — Habits: undo (ROADMAP 4.2.3 for Habits)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start now. Branch `feat/habits-undo` from `origin/main`.

## Purpose
When the user marks a habit done, or deletes a habit or a check-in, show a 5-second "Undo" message that restores it.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Files you must not change
Everything else. In particular do not change `lib/core/**`, `lib/app/**`, `pubspec.yaml`, `ROADMAP.md`, `prompts/**`.

## What already exists
- `lib/core/widgets/undo_snack.dart` provides `showUndoSnack(BuildContext, String message, VoidCallback onUndo)`. Import it from `core` only. Use it; do not write a second snackbar helper.

## Tasks
1. In the Habits logic, make the action that marks a habit done return the previous state (or null if nothing changed).
2. Add a `restore` method that puts the previous state back and saves it.
3. Wire the undo snackbar in the Habits screen for: mark done, and delete (if delete exists).
4. Tests: mark done then restore returns the previous state; restore saves; the snackbar is shown (widget test, optional if it stays under 120 lines per file).

## Rules
- Every Dart file: 120 lines or fewer, also in `test/`.
- Logic must not call `DateTime.now()` directly; use the clock.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI; fix every warning.
- `flutter test`
- CI green.

## PR
Title: "Habits: undo (4.2.3)". Body: changed files, test count before/after, anything not done.
