# 020 — Universal "Send to..." handoffs

## Identity
You are **Agent D**. You work only on the shared handoff files listed below.

## Start condition
Start after `019-backup-restore` is merged. Create branch `feat/send-to` from `origin/main`.

## Purpose
Make the toolkit feel connected: any captured text can move to another installed tool through `HandoffInbox`, using one shared action sheet.

## Files you may change
- `lib/core/mini_app/**`
- `lib/core/widgets/**`
- `lib/app/**`
- `lib/mini_apps/brain_dump/**`
- `lib/mini_apps/wins/**`
- `test/core/mini_app/**`, `test/mini_apps/brain_dump/**`, `test/mini_apps/wins/**`

## Files you must not change
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Cross-app communication uses `HandoffInbox` only. No mini app imports another mini app.
- Comments are allowed.

## Tasks
1. **Targets** (`lib/core/mini_app/handoff_target.dart`): a small value type `HandoffTarget(id, label, icon)` and a default list of known target ids. No imports of mini apps from `core/`.
2. **Sheet** (`lib/core/widgets/send_to_sheet.dart`): `showSendToSheet(context, payload)` lists only targets whose mini app is installed, writes the payload through `HandoffInbox`, and returns the chosen target. Empty payload shows nothing to send.
3. **Wiring** (`lib/app/**`): expose installed target ids (from `NestController`/registry) to the sheet without core importing mini apps.
4. **Adopters**: add a "Send to" action to Brain Dump items and Wins entries.
5. **Tests** (`test/core/mini_app/`, plus the two adopted apps): only installed targets listed, payload written to the inbox, empty payload ignored, unknown target id does nothing.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
