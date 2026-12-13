# 027 — Android home-screen widgets

## Identity
You are **Agent F**. You work only on the Android and widget files listed below.

## Start condition
Start after `026-data-versioning` is merged. Create branch `feat/home-widgets` from `origin/main`.

## Purpose
Put Today's three items and a quick-add shortcut on the Android home screen, because opening the app is the hardest step.

## Files you may change
- `android/**`
- `lib/features/widgets/**` (new)
- `test/features/widgets/**` (new)
- `lib/app/**` (wiring only)
- `pubspec.yaml` (only with owner approval for the widget plugin)

## Files you must not change
- `lib/mini_apps/**`
- `lib/core/**` except a minimal wiring change if unavoidable (note it in the PR)
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- The widget reads only local data. Quick-add writes a handoff; it never starts a network call.
- Follow the existing Android Kotlin/Java setup and Gradle version; do not upgrade Gradle in this task.
- Comments are allowed.

## Tasks
1. **Plugin**: check whether a maintained Flutter widget plugin is already available to the project; if a new dependency is required, request owner approval in the PR before adding it.
2. **Payload builder** (`lib/features/widgets/widget_payload.dart`): pure Dart that turns Today items into the widget JSON (title, three lines, date) with an injected clock. Unit-testable without Flutter UI.
3. **Android widget** (`android/**`): a simple 4x2 widget with the date, up to three items, and a tap target that opens `today` via a deep link or app route.
4. **Refresh**: update the widget when Today changes and once per day using the platform's supported mechanism. No polling loops.
5. **Quick add**: a second small widget or a shortcut that opens the app on the quick-capture sheet.
6. **Tests** (`test/features/widgets/`): payload shape for 0/1/3 items, long item truncation, date label, clock injection.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- `flutter build apk --debug` succeeds
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, dependency approval status, anything not done or not verified.
