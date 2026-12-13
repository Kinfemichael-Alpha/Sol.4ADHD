# 023 — Accessibility and comfort settings

## Identity
You are **Agent D**. You work only on the settings/theme files listed below.

## Start condition
Start after `022-momentum` is merged. Create branch `feat/accessibility` from `origin/main`.

## Purpose
Let users make the app comfortable: reduce motion, larger text, and a higher-contrast theme.

## Files you may change
- `lib/core/settings/**`
- `lib/core/theme/**`
- `lib/app/**`
- `lib/features/settings/**`
- `test/core/settings/**`

## Files you must not change
- `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Settings must persist through the existing settings store.
- Comments are allowed.

## Tasks
1. **Settings model** (`lib/core/settings/app_settings.dart`): add `reduceMotion` (bool, default false), `textScale` (1.0-1.3, default 1.0), `highContrast` (bool, default false) with clamping.
2. **Apply** (`lib/app/**`): wrap the app in `MediaQuery.withClampedTextScaling` or `MediaQuery` textScaler using `textScale`; pass reduce-motion to the theme/animation policy; apply a high-contrast color set when enabled.
3. **Theme** (`lib/core/theme/**`): a high-contrast variant of light and dark that keeps AA contrast for text and large controls.
4. **Settings UI** (`lib/features/settings/**`): a Comfort section with a reduce-motion switch, a text-size slider with labels, and a high-contrast switch.
5. **Tests** (`test/core/settings/`): defaults, clamping, persistence round trip.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
