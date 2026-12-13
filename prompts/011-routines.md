# 011 — Routines mini app

## Identity
You are **Agent E**. You work only on the Routines files.

## Start condition
Start after the v1.1 mini apps are merged to `main`. Create branch `feat/routines` from `origin/main`.

## Purpose
Help the user move through a morning or evening routine one step at a time, without a wall of tasks.

## Files you may change
- `lib/mini_apps/routines/**` (new)
- `test/mini_apps/routines/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`. The reviewer registers the app.

## Deliverable
Expose `routinesMiniApp` in `lib/mini_apps/routines/routines_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.habit`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only. Do not import other mini apps.
- No punishment copy: no "you failed", no broken-streak language.
- Comments are allowed.

## Tasks
1. **Model** (`data/routine.dart`): `id`, `name` (max 80, trimmed, not empty), ordered `List<RoutineStep>` where a step has `id`, `text` (max 120), and `done` for today. JSON encode/decode like `habit.dart`.
2. **Repository** (`data/routine_repository.dart`): load and save under `routines.items` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/routines_controller.dart`):
   - create and delete a routine;
   - `start(routineId)` sets the current step to the first unfinished step;
   - `next(routineId)` marks the current step done and advances;
   - progress resets at the start of a new local day (compare date-only values from `clock`);
   - `progress(routineId)` returns done/total;
   - a `RoutineRun` view exposes the current step and whether the routine is finished.
4. **UI** (`ui/screens/routines_screen.dart` and widgets): list of routines with progress; a run screen with a big "Next" button, "Done" state, and "Start again" that is allowed but never required. Keep the list short and calm.
5. **Tests** (`test/mini_apps/routines/`): create/delete, next advances and persists, day change resets progress but keeps routines, empty name rejected, JSON round trip.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings also fail CI.
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
