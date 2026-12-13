# 015 — Chore Sprint mini app

## Identity
You are **Agent E**. You work only on the Chore Sprint files.

## Start condition
Start after `014-decision-helper` is merged. Create branch `feat/chore-sprint` from `origin/main`.

## Purpose
Make housework startable: pick a short sprint, get one small chore, work until the timer ends, then stop without guilt.

## Files you may change
- `lib/mini_apps/chore_sprint/**` (new)
- `test/mini_apps/chore_sprint/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `choreSprintMiniApp` in `lib/mini_apps/chore_sprint/chore_sprint_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.start`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Model** (`data/chore.dart`): `id`, `text` (max 120), `lastDone` (nullable date-only). A seeded starter list may live in `data/starter_chores.dart`.
2. **Sprint** (`data/sprint.dart`): `choreId`, `startedAt`, `minutes`, `finished`. JSON encode/decode.
3. **Repository** (`data/chore_repository.dart`): load and save under `chores.log` through `KeyValueStore`; also persist the custom chore list under `chores.items`. Call `refresh()` on load.
4. **Logic** (`logic/chore_sprint_controller.dart`):
   - `start(minutes)` picks the least-recently-done chore with the injected random, creates a sprint;
   - `remaining(now)` returns `Duration` clamped at zero;
   - `finish()` marks the sprint done and stamps the chore;
   - `skip()` starts another chore without recording a failure;
   - reject invalid durations (allowed: 5, 10, 15 minutes).
5. **UI** (`ui/screens/chore_sprint_screen.dart` and widgets): duration chips, "Pick a chore", big countdown, "Done" and "Stop early" (both allowed). Recent history list.
6. **Tests** (`test/mini_apps/chore_sprint/`): duration validation, countdown clamps, finish stamps the chore, skip records nothing negative, least-recent selection, persistence.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
