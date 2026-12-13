# 014 — Decision Helper mini app

## Identity
You are **Agent E**. You work only on the Decision Helper files.

## Start condition
Start after `013-weekly-review` is merged. Create branch `feat/decision-helper` from `origin/main`.

## Purpose
Break decision paralysis: list two to four options and let an offline random pick break the tie, without shame.

## Files you may change
- `lib/mini_apps/decision_helper/**` (new)
- `test/mini_apps/decision_helper/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `decisionHelperMiniApp` in `lib/mini_apps/decision_helper/decision_helper_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.calm`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Randomness must be injectable (`Random` with an optional seed) so tests are deterministic.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Model** (`data/decision.dart`): `id`, `question` (max 200), `options` (2-4, each max 80, trimmed), `chosen` (nullable), `createdAt`. JSON encode/decode.
2. **Repository** (`data/decision_repository.dart`): load and save under `decisions.log` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/decision_controller.dart`):
   - `create(question, options)` rejects fewer than two or more than four options with a clear result;
   - `pick(id)` chooses an option with the injected random and stores it;
   - `reroll(id)` picks again and updates the stored choice;
   - `recent(limit)` returns newest first;
   - injected `clock`.
4. **UI** (`ui/screens/decision_screen.dart` and widgets): question field, dynamic option fields, "Pick for me" button, result card with "Pick again", recent decisions list.
5. **Tests** (`test/mini_apps/decision_helper/`): rejects invalid option counts, deterministic pick with a seeded random, reroll updates, empty question rejected, persistence.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
