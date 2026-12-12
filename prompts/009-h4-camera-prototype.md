# 009 — H4: Move camera counter (prototype)

## Identity
You are **Agent B**. You work only on the Move files. Do not touch any other folder.

## Start condition
Start only after PR #8 (`feat/h3-move-manual`) is merged into `main`. Then create branch `feat/h4-move-camera` from `origin/main`. If PR #8 is not merged yet, stop and report.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`, `lib/mini_apps/habits/**`, `lib/mini_apps/reminders/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`
- `prompts/**`, `.github/**`
- Do not edit `installed_mini_apps.dart`.

## Hard privacy rules
- Video frames stay in memory only. Never write frames or video to disk, to the network, or to logs.
- No network calls. Pose detection runs on the device only.
- If camera permission is denied, the screen falls back to the manual counter from H3 and shows a short English message.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI service, no analytics, no ads.
- Logic must be testable without the camera: keep the rep-counting state machine pure, and take pose data as input.

## Tasks
1. **Rep counter logic** (`logic/pose_rep_counter.dart`): pure state machine with states `up` and `down`. A rep counts only when the body moves from `down` to `up` after a full descent. Add a minimum confidence threshold and a debounce of a few frames so noise does not count. Pure function, no Flutter imports.
2. **Pose source interface** (`data/pose_source.dart`): an abstract class that emits a simple `PoseFrame` (for example, shoulder and hip height ratio, with a confidence value). Provide a fake implementation for tests in `test/`.
3. **Camera adapter** (`data/camera_pose_source.dart`): uses the `camera` package and `google_mlkit_pose_detection` to produce `PoseFrame`s. This is the only file that imports these packages. Add them to `pubspec.yaml` only if this task requires it, and report that in the PR body.
4. **Screen** (`ui/screens/camera_count_screen.dart`): shows the camera preview, the current count, a Start and Stop button, and a "Use manual counter" fallback.
5. **Tests**: the rep counter counts a clean rep sequence correctly, ignores noise below the confidence threshold, and does not double count during a pause.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Deliverable
Open PR titled `H4: Move camera counter (prototype)`. The PR body lists changed files, test count, whether `pubspec.yaml` changed and why, and anything not verified on a real device.
