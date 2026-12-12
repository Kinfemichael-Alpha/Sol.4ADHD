# 000 — Master instructions (read this first)

## Sources (read before starting)
1. `BLUEPRINT.md` — goals, rules, and the "Habits family" section (the detailed scope for H1–H5).
2. `ROADMAP.md` — which steps are already done (✅).
3. `ARCHITECTURE.md` — folder layout and import rules.
4. `prompts/README.md` — workflow rules and the file ownership table.

## Order of work
- Your task file tells you exactly what to do. Do only that task.
- Work only inside the files listed as yours in your task file.
- Finish one task per PR. Do not start the next step in the same PR.

## Branches and PRs
- Branch from `origin/main` with the name given in your task file.
- Never push directly to `main`.
- PR title: as given in your task file.
- PR body: list changed files, test results, and anything not done.

## Technical rules
- Every Dart file: 120 lines or fewer.
- Imports follow `ARCHITECTURE.md`. A mini app never imports another mini app; cross-app communication uses `HandoffInbox` only.
- Logic (`logic/`) must be testable without Flutter UI. Do not call `DateTime.now()` directly in logic; take a `clock` function.
- All UI text is English.
- No AI, no network calls, no analytics, no ads, no payment code.
- No secrets, keys, or passwords in code or docs.
- Comments are allowed.

## Checks before you open the PR (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI on the PR must be green.

## Report (in English, in the PR body)
- Changed files.
- Test count before and after.
- Anything not done or not verified.
