# 022 — Momentum (streak-free weekly view)

## Identity
You are **Agent D**. You work only on the Home/shared files listed below.

## Start condition
Start after `021-quick-capture` is merged. Create branch `feat/momentum` from `origin/main`.

## Purpose
Show gentle weekly momentum ("you showed up 4 days") without streaks, points, or punishment.

## Files you may change
- `lib/features/home/momentum/**` (new)
- `lib/features/home/**` (insert the card only)
- `lib/app/**`
- `test/features/home/**`

## Files you must not change
- `lib/core/**` except a minimal wiring change if unavoidable (note it in the PR)
- every folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Logic must not call `DateTime.now()` directly; take a `clock` function.
- Read-only: Momentum never writes to or deletes other apps' data.
- Comments are allowed.

## Tasks
1. **Service** (`lib/features/home/momentum/momentum_service.dart`): takes a list of `MomentumSource(name, days: Future<Set<DateTime>> Function())` and a `clock`. Returns, for the last 7 local days, how many sources had activity and whether the day had any activity.
2. **App wiring** (`lib/app/**`): the app layer may import mini apps, so build the sources there using each app's data model and store keys: wins days (`wins.items`), habit activity (`habits.log` plus `habits.items`), and Today items (`today.items`). Skip bad entries defensively. `features/` must not import `mini_apps/`.
3. **Card** (`lib/features/home/momentum/momentum_card.dart`): accepts a prepared summary value (no mini app imports). "This week" with 7 soft dots, the sentence "You showed up N days", and no streak or percentage failure state. Empty week copy is kind. The app layer passes the card or summary into `HomeScreen`.
4. **Tests** (`test/features/home/`): day counting across sources, dedupe, empty week, 7-day window, bad JSON ignored, clock injection.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
