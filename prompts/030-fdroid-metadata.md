# 030 — F-Droid metadata and store text (ROADMAP H5)

## Identity
You are **Agent A**. This step adds text files only. You do not change code, Gradle or `pubspec.yaml`.

## Start condition
Start after `029` is open. Branch `docs/fdroid-metadata` from the latest `origin/main`.

## Purpose
Prepare the text F-Droid needs. Claude will wire the build and signing later.

## Files you may create
- `fastlane/metadata/android/en-US/title.txt` — `Solnest: ADHD Toolkit`
- `fastlane/metadata/android/en-US/short_description.txt` — 80 characters or fewer
- `fastlane/metadata/android/en-US/full_description.txt` — under 4000 characters
- `fastlane/metadata/android/en-US/changelogs/1.txt` — first release notes
- `docs/FDROID.md` — checklist for Claude: license (Apache-2.0), no trackers, no network, no anti-features, build steps (`flutter build apk --release`)

## Content rules (strict)
- Never say the app treats, cures or diagnoses ADHD. Say it is a set of small tools that some people with ADHD find useful.
- Say clearly: works offline, no account, no ads, no tracking, no AI, your data stays on the phone.
- Describe only features that exist now: First Step, Brain Dump, Visual Timer, Reminders, Habits, Wins, Move, Backup, Weekly review. Do not promise future features.
- Move: say the camera mode, if mentioned, does not record or send video. If unsure, leave the camera out.
- English only, plain words, no hype.

## Checks
- `dart run tool/check_architecture.dart`, `flutter analyze --no-fatal-infos`, `flutter test`, CI green (nothing in `lib/` changes).

## PR
Title: "Docs: F-Droid metadata (H5)". Body: files added and anything unclear.
