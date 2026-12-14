# 022 — Move: camera counter, code only behind an interface (ROADMAP 4.1.12)

## Identity
You are **Agent B**. You work only on the Move files.

## Start condition
Start after `021` is merged. Branch `feat/move-camera-prep` from `origin/main`.

## Important limit
You must NOT add packages to `pubspec.yaml`. Claude adds the ML Kit and camera packages after review. Your job is to make the camera code ready so that adding the packages is a small step.

## Purpose
Make the camera push-up counter use a `PoseSource` implementation that can be swapped in. Keep the current prototype working.

## Files you may change
- `lib/mini_apps/move/**`
- `test/mini_apps/move/**`

## Tasks
1. Confirm `PoseSource` in `lib/mini_apps/move/data/pose_source.dart` is the only way the counter gets poses. The counter logic must not know about the camera.
2. Add a `FakePoseSource` in `test/mini_apps/move/` that emits a scripted list of poses, and test the rep counting with it: 3 reps counted from a sequence of up and down poses; a noisy low-confidence pose is ignored.
3. Add a `camera_count_permission.dart` helper that describes the camera permission state as a plain enum (granted, denied, permanentlyDenied). Do not request the permission yet.
4. Show a clear message when the camera is not available: "Camera counting is not available on this phone. Use the manual counter."
5. Write in the PR body exactly which packages Claude must add and which files will then change.

## Privacy rules (must hold)
- No video is written to disk. No frame is sent over the network. No frame is saved to a file.
- Store only the rep count.

## Rules
- Every Dart file and test file: 120 lines or fewer.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Move: camera counter prep behind PoseSource (4.1.12)". Body: changed files, test counts, packages needed, what is not done.
