# 028 — Encrypted backup file (Pro)

## Identity
You are **Agent D**. You work only on the backup/Pro files listed below.

## Start condition
Start after `026-data-versioning` is merged and the Pro gate exists. Create branch `feat/encrypted-backup` from `origin/main`.

## Purpose
Let Pro users keep a password-protected backup of their offline data.

## Files you may change
- `lib/core/backup/**`
- `lib/features/settings/**`
- `test/core/backup/**`

## Files you must not change
- `lib/mini_apps/**`
- `lib/app/**` except wiring the Pro check (note it in the PR)
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml` (dependency needs owner approval), `android/**`, `prompts/**`, `.github/**`

## Deliverable
A password-based export/import path that reuses the JSON backup from task 019. No network and no cloud.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- No secrets in code or logs. Never log the password or the key.
- Do not add a dependency without the owner's approval in the PR description.
- Comments are allowed.

## Tasks
1. **Crypto port** (`lib/core/backup/backup_cipher.dart`): an interface with `encrypt(String json, String password)` and `decrypt(String envelope, String password)`. Use PBKDF2 or Argon2 with a random salt and AES-GCM; pick a well-maintained Dart package and put the choice in the PR.
2. **Envelope**: JSON with `version`, `kdf`, `salt`, `nonce`, and base64 `ciphertext`. Reject unknown versions and wrong passwords with a clear result, never an exception.
3. **UI** (`lib/features/settings/**`): password + confirm, encrypt and copy, paste envelope and decrypt with a warning before overwrite.
4. **Tests** (`test/core/backup/`): round trip, wrong password fails cleanly, tampered ciphertext fails, random salt produces different envelopes, empty password rejected.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, dependency choice, anything not done or not verified.
