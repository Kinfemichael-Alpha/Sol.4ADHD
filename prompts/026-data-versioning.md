# 026 — Data versioning and migrations

## Identity
You are **Agent D**. You work only on the storage/app files listed below.

## Start condition
Start after `025-local-search` is merged. Create branch `feat/data-versioning` from `origin/main`.

## Purpose
Protect user data when store formats change: a schema version and ordered migrations that run once at startup.

## Files you may change
- `lib/core/storage/**`
- `lib/app/**`
- `test/core/storage/**`

## Files you must not change
- `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Migrations must be idempotent and must never run backwards.
- Comments are allowed.

## Tasks
1. **Version key** (`lib/core/storage/schema.dart`): `schema_version` int stored through `KeyValueStore`, with `readVersion()` and `writeVersion()`.
2. **Runner** (`lib/core/storage/migration_runner.dart`): takes an ordered `List<Migration>` (`from` version, `Future<void> Function(KeyValueStore)`), runs only migrations newer than the stored version, then writes the latest version. A fresh install jumps straight to the latest.
3. **Startup** (`lib/app/**`): run migrations once before the first screen reads data.
4. **Tests** (`test/core/storage/`): fresh install, sequential migration order, already-current is a no-op, newer stored version is left untouched, a failing migration does not advance the version.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
