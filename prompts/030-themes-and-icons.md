# 030 — Themes and icon packs

## Identity
You are **Agent D**. You work only on the theme/settings files listed below.

## Start condition
Start after `023-accessibility` is merged. Create branch `feat/themes-and-icons` from `origin/main`.

## Purpose
Let users pick a calm color mood and a simpler icon style, stored locally.

## Files you may change
- `lib/core/theme/**`
- `lib/core/settings/**`
- `lib/features/settings/**`
- `lib/app/**`
- `test/core/theme/**`, `test/core/settings/**`

## Files you must not change
- `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- No image assets; use Material icons and existing tints.
- Comments are allowed.

## Tasks
1. **Palettes** (`lib/core/theme/**`): at least three named moods (Calm, Warm, Night) for light and dark, built only from `Color` constants. Keep every text/background pair at AA contrast.
2. **Settings** (`lib/core/settings/**`): `themeMood` and `iconStyle` (`rounded`, `outlined`) with defaults and persistence.
3. **Apply** (`lib/app/**`): choose the theme by mood and pass the icon style down through a small inherited widget or theme extension.
4. **Settings UI** (`lib/features/settings/**`): mood picker with previews and an icon-style switch.
5. **Tests** (`test/core/theme/`, `test/core/settings/`): every mood resolves for light and dark, persistence, invalid stored values fall back to defaults.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
