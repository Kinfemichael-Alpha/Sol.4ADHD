# 029 — Template packs (First Step and Routines)

## Identity
You are **Agent E**. You work only on the First Step and Routines files.

## Start condition
Start after `011-routines` is merged. Create branch `feat/template-packs` from `origin/main`.

## Purpose
Remove the blank page: ready-made step lists for common chores and ready-made morning/evening routines.

## Files you may change
- `lib/mini_apps/first_step/**`
- `lib/mini_apps/routines/**`
- `test/mini_apps/first_step/**`, `test/mini_apps/routines/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Templates are static constants; no generated content and no network calls.
- Comments are allowed.

## Tasks
1. **First Step templates** (`lib/mini_apps/first_step/data/step_templates.dart`): at least six chores (laundry, dishes, kitchen reset, bathroom, paperwork, pack a bag), each with 4-8 small, concrete steps. A template is a name plus ordered steps.
2. **First Step UI**: a "Use a template" action that opens the existing add flow pre-filled, and saves through the current repository. Never overwrite an existing task.
3. **Routine templates** (`lib/mini_apps/routines/data/routine_templates.dart`): morning, evening, and "leaving the house" routines of 3-6 steps.
4. **Routines UI**: a "Start from a template" action that creates a normal routine the user can edit.
5. **Tests** (`test/mini_apps/first_step/`, `test/mini_apps/routines/`): every template is non-empty, step text respects the length limit, applying a template creates the expected items, applying twice creates twice (no silent merge), existing tests still pass.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
