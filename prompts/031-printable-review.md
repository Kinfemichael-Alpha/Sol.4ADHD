# 031 — Printable weekly review export

## Identity
You are **Agent E**. You work only on the Weekly Review files.

## Start condition
Start after `013-weekly-review` is merged. Create branch `feat/printable-review` from `origin/main`.

## Purpose
Turn the weekly review into plain text the user can copy or print, so progress is visible away from the phone.

## Files you may change
- `lib/mini_apps/weekly_review/**`
- `test/mini_apps/weekly_review/**`

## Files you must not change
- `lib/app/**`, `lib/core/**`
- every other folder under `lib/mini_apps/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`, `android/**`, `prompts/**`, `.github/**`

## Deliverable
A "Copy as text" action in the Weekly Review screen. No PDF library and no new dependency.

## Rules
- Every Dart file: 120 lines or fewer.
- All UI text is English.
- No AI, no network, no analytics, no ads.
- The text builder is pure Dart and unit-testable without Flutter UI.
- Comments are allowed.

## Tasks
1. **Builder** (`lib/mini_apps/weekly_review/logic/review_text.dart`): `buildReviewText(review)` returns plain text with the week label, best win, hard part, one change, and a short encouraging footer. Handle empty optional fields with a dash.
2. **History builder** (`buildHistoryText(reviews, limit)`): newest first, separated by blank lines.
3. **UI**: add "Copy this week" and "Copy history" actions using `Clipboard.setData`, with a confirmation snackbar.
4. **Tests** (`test/mini_apps/weekly_review/`): single review text, empty fields, history ordering and limit, no trailing double blank lines.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in the PR body, English)
- Changed files, test count before/after, anything not done or not verified.
