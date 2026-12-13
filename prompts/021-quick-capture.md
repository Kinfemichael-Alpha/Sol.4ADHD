# 021 — Global quick capture

## Identity
You are **Agent D**. You work only on the Home/shared files listed below.

## Start condition
Start after `020-send-to` is merged. Create branch `feat/quick-capture` from `origin/main`.

## Purpose
Save a thought in one tap from Home without opening a mini app first.

## Files you may change
- `lib/features/home/**`
- `lib/app/**`
- `test/features/home/**` (new)

## Files you must not change
- `lib/core/**` except a minimal wiring change if unavoidable (note it in the PR)
- every folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Use `HandoffInbox` with target `brain_dump`; do not import Brain Dump logic from Home.
- Comments are allowed.

## Tasks
1. **Widget** (`lib/features/home/quick_capture.dart`): a persistent "Capture a thought" field or FAB that opens a small sheet with a text field and Save.
2. **Behavior**:
   - empty or whitespace-only input is ignored;
   - text is trimmed and capped at 500 characters with a visible counter;
   - saving writes a `brain_dump` handoff and closes the sheet;
   - if Brain Dump is not installed, offer "Add Brain Dump" and add it before sending.
3. **Home wiring**: place the entry point where it is reachable from the first screen without scrolling.
4. **Tests** (`test/features/home/`): handoff written, empty ignored, 500-char cap, add-when-missing path.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
