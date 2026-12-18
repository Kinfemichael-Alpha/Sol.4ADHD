# F-Droid metadata checklist (for Claude)

This file lists the facts F-Droid needs. The store text lives in `fastlane/metadata/android/en-US/`.

## App facts

| Item | Value |
|---|---|
| App name | Solnest: ADHD Toolkit |
| Application ID | `app.solnest.solnest` |
| Version | `0.1.0+1` (versionCode 1) |
| License | Apache License 2.0 (`LICENSE`) |
| Source code | `https://github.com/Kinfemichael-Alpha/Sol.4ADHD` |
| Platforms | Android |
| Price | Free |
| Category | Health and Fitness (or Medical, if F-Droid asks) |

## Tracking and anti-features

- License: Apache-2.0. No proprietary code.
- No trackers: no analytics, no crash reporting, no ads, no Google Play Services.
- No network: the app makes no network calls. All data stays in local storage
  (`shared_preferences`). Backup copies text to the clipboard only.
- No anti-features: no ads, no in-app purchases, no account, no AI.
- Permissions in `android/app/src/main/AndroidManifest.xml`: `POST_NOTIFICATIONS`,
  `SCHEDULE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED` and `VIBRATE` (all for Reminders).
  There is no `INTERNET` permission in the main manifest; only the debug and
  profile manifests have `INTERNET` for Flutter tooling. Check the merged release
  manifest before upload.
- Dependencies: Flutter SDK, `shared_preferences`, `flutter_local_notifications`,
  `flutter_timezone`, `timezone`, `material_ui`. All are open source.

## Store text check

- `fastlane/metadata/android/en-US/title.txt`: `Solnest: ADHD Toolkit`.
- `fastlane/metadata/android/en-US/short_description.txt`: 80 characters or fewer.
- `fastlane/metadata/android/en-US/full_description.txt`: under 4000 characters.
- `fastlane/metadata/android/en-US/changelogs/1.txt`: first release notes.
- The text says it is a self-help tool and does not treat, cure or diagnose ADHD.
- The text says it works offline, with no account, no ads, no tracking, no AI,
  and that data stays on the phone.

## Build steps

F-Droid builds from source. The release keystore is not needed for the F-Droid
build; F-Droid signs with its own key.

```
flutter pub get
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`.
The build has no flavor and no signing config requirement for a debug-signed
or F-Droid-signed build. See `docs/RELEASE.md` for the owner's signed release
via GitHub Actions; do not use that keystore for F-Droid.

## Still to do by Claude

- Check the merged `AndroidManifest.xml` has no `INTERNET` permission.
- Add an F-Droid metadata file if the repository needs one outside `fastlane/`.
- Choose the final F-Droid category.
- Confirm the build runs with the F-Droid SDK and no Google services.
