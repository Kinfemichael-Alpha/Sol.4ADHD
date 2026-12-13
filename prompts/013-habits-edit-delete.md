# 013 — Habits: edit and delete UI (ROADMAP 4.1.10)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start after `012` is merged. Branch `feat/habits-edit-delete` from `origin/main`.

## Purpose
Let the user rename a habit and delete it. Check first whether this already exists; if it does, only fill in the missing parts and say so in the PR.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Tasks
1. Long-press or an edit icon on a habit opens a small screen or dialog to edit the name.
2. Delete asks for confirmation ("Delete this habit?" with Cancel and Delete). After delete, show the undo snackbar from `core/widgets/undo_snack.dart`.
3. Editing an empty name is rejected. Max 60 characters.
4. Tests: rename saves; empty name rejected; delete removes the habit and its check-ins; undo restores it.

## Rules
- Every Dart file: 120 lines or fewer, including tests.
- Targets 48 dp or larger for buttons (TalkBack friendly; label every icon button with a tooltip).
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Habits: edit and delete (4.1.10)". Body: changed files, test counts, what was already there.
