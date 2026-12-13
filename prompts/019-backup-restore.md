# 019 — Backup and restore (JSON)

## Identity
You are **Agent D**. You work only on the shared backup files listed below.

## Start condition
Start after `018-reset-breathing` is merged. Create branch `feat/backup-restore` from `origin/main`.

## Purpose
Give users a way to move or keep their offline data: copy a JSON backup to the clipboard and restore it by pasting it back.

## Files you may change
- `lib/core/backup/**` (new)
- `lib/app/**` (wiring only)
- `lib/features/settings/**`
- `test/core/backup/**` (new)

## Files you must not change
- `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Deliverable
A Settings screen with "Copy backup" and "Restore from clipboard". No file picker, no network, no new dependency.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads, no payment code.
- `core/` must not import mini apps. The app layer builds the backup manifest and passes it in.
- Never overwrite data on an invalid or partial restore. Validate first, then write.
- Comments are allowed.

## Tasks
1. **Manifest** (`lib/core/backup/backup_manifest.dart`): describes each entry as `key` + kind (`list`, `string`, `bool`). The app layer supplies the list of known keys.
2. **Service** (`lib/core/backup/backup_service.dart`):
   - `export()` reads every manifest entry through `KeyValueStore` and returns pretty JSON with `app`, `schemaVersion`, `exportedAt` and `entries`;
   - `restore(String raw)` parses and validates everything first; unknown keys are skipped, malformed values reject the whole restore with a clear result;
   - `restore` never throws on bad input.
3. **Wiring** (`lib/app/**`): build the manifest from the current mini app store keys and inject the service through `AppScope` or a provider used by Settings.
4. **UI** (`lib/features/settings/**`): a Backup section with Copy, Paste-restore field or dialog, confirmation before overwrite, and a success/failure message.
5. **Tests** (`test/core/backup/`): round trip with `MemoryStore`, invalid JSON rejected without writes, partial/invalid entry rejected, unknown keys ignored, `exportedAt` uses the injected clock.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
