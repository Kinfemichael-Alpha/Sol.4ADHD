# 025 — Local content search

## Identity
You are **Agent D**. You work only on the search/Home files listed below.

## Start condition
Start after `024-pause-mode` is merged. Create branch `feat/local-search` from `origin/main`.

## Purpose
Find a saved thought, reminder, win, or today item by text, fully offline.

## Files you may change
- `lib/features/search/**` (new)
- `lib/features/home/**` (entry point only)
- `lib/app/**`
- `test/features/search/**` (new)

## Files you must not change
- `lib/core/**` except a minimal wiring change if unavoidable (note it in the PR)
- every folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- Read-only; never write to other apps' stores.
- Comments are allowed.

## Tasks
1. **Service** (`lib/features/search/search_service.dart`): accepts `SearchSource(label, key, textField, timestampField)` descriptors from the app layer, reads lists through `KeyValueStore`, decodes defensively, and returns matches case-insensitively.
2. **Wiring** (`lib/app/**`): register sources for Brain Dump, Reminders, Wins, and Today using their existing store keys. `lib/features/search/**` must stay free of `mini_apps/` imports; it only sees descriptors and raw strings.
3. **UI** (`lib/features/search/search_screen.dart`): a search field, grouped results by source with the matched text and a relative date, an empty state, and a clear action. Tapping a result opens nothing for now, but shows a detail dialog with the full text.
4. **Tests** (`test/features/search/`): case-insensitive match, empty query returns nothing, bad JSON entries skipped, source grouping, result count.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
