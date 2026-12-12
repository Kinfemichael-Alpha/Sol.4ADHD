# 007 — H3: Move manual counter

## Identity
You are **Agent B**. You work only on the Move files listed below. Do not touch any other folder.

## Files you may change
- `lib/mini_apps/move/**` (new)
- `test/mini_apps/move/**` (new)

## Files you must not change
- `lib/app/**`, `lib/core/**`, `lib/mini_apps/habits/**`
- `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `BLUEPRINT.md`, `pubspec.yaml`
- `prompts/**`, `.github/**`, `android/**`
- `lib/app/installed_mini_apps.dart` — do **not** register your app there. Claude registers it after review.

## Branch and PR
- Branch: `feat/h3-move-manual`, created from `origin/main`.
- PR title: `H3: Move manual counter`.
- PR body: changed files, test results, anything not done.

## Deliverable
Expose the mini app as a top-level final value in `lib/mini_apps/move/move_mini_app.dart`, named `moveMiniApp`, with the same shape as `habitsMiniApp`. Do not register it in the app.

## Tasks
1. **Session model** (`logic/move_session.dart`): an exercise (`pushUp`, `squat`, `plank`), a goal (count or seconds), and a state (`idle`, `running`, `finished`).
2. **Counter** (`logic/move_counter.dart`): `increment()` and `undo()`. The count never goes below 0. For `plank`, a timer that takes a `clock` function; no direct `DateTime.now()`.
3. **Storage** (`data/move_repository.dart`): save finished sessions only, as count and exercise, using `KeyValueStore` with the key `move.history`.
4. **UI** (`ui/screens/move_screen.dart` and widgets): pick an exercise, set a goal, a large "+1" button, "Undo", and "Finish". When finished, show a short "Well done" summary.
5. **Hand-off to Habits**: no direct import. On finish, send `MiniAppHandoff(fromId: 'move', toId: 'habits', payload: '<exercise name>')` through `AppScope.of(context).inbox`.
6. **Tests** in `test/mini_apps/move/`: increment, undo, no value below 0, history is saved, a finished session has state `finished`.

## Do not
- Use the camera (that is H4).
- Add AI, network, analytics, or ads.
- Import any other mini app.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI green on the PR.

## Report (in English, in the PR body)
- Changed files (all inside `lib/mini_apps/move/` or `test/mini_apps/move/`).
- Test count.
- Where `moveMiniApp` is defined.
