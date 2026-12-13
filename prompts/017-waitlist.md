# 017 — Waitlist mini app

## Identity
You are **Agent E**. You work only on the Waitlist files.

## Start condition
Start after `016-time-anchor` is merged. Create branch `feat/waitlist` from `origin/main`.

## Purpose
Reduce impulse purchases: park a want, revisit it after a cooling-off period, then decide keep or drop.

## Files you may change
- `lib/mini_apps/waitlist/**` (new)
- `test/mini_apps/waitlist/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart` or `mini_app_category.dart`.

## Deliverable
Expose `waitlistMiniApp` in `lib/mini_apps/waitlist/waitlist_mini_app.dart`, same shape as `habitsMiniApp`. Use `MiniAppCategory.money`.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no camera, no notifications.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Imports: `core/` and your own folder only.
- Comments are allowed.

## Tasks
1. **Model** (`data/wait_item.dart`): `id`, `name` (max 120), `note` (max 200), `price` (optional, >= 0), `addedAt`, `waitDays` (1-90), `status` (`waiting` or `dropped` or `kept`). JSON encode/decode.
2. **Repository** (`data/waitlist_repository.dart`): load and save under `waitlist.items` through `KeyValueStore`. Call `refresh()` on load.
3. **Logic** (`logic/waitlist_controller.dart`):
   - `add(name, {note, price, waitDays})` rejects empty names and invalid wait days;
   - `readyItems(now)` returns waiting items whose cooling-off date has passed;
   - `waitingItems(now)` returns the rest;
   - `decide(id, keep)` sets kept or dropped and stamps the decision;
   - `remove(id)`;
   - injected `clock`.
4. **UI** (`ui/screens/waitlist_screen.dart` and widgets): "Still waiting" list with days left, "Ready to decide" list with Keep / Drop, a short "Let it go" archive. No shaming copy.
5. **Tests** (`test/mini_apps/waitlist/`): cooling-off math, ready vs waiting split, keep/drop persists, empty name rejected, invalid wait days rejected.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
