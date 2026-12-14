# Agent B queue (Move)

Read `prompts/000-master.md` first. Then do these in order. One PR open at a time.

1. `017` — plank timer in the background.
2. `018` — just start 2-minute timer.
3. `019` — silent focus timer.
4. `020` — form tips, then personal bests (two PRs).
5. `021` — end-of-plank cue.
6. `022` — camera counter prep behind PoseSource. No packages in pubspec.
7. `023` — spoken time labels.
8. `024` — body doubling timeline, no audio.
9. `027` — store the date with each session (needed by Weekly review).

Rules for every step:
- `git fetch origin main` and branch from `origin/main` before starting a step.
- Start the next step only after the previous PR is merged by Claude. If a PR is waiting, you may fix review comments on it, nothing else.
- Never force push. Never push to `main`. Never edit `pubspec.yaml`.
- Only files under `lib/mini_apps/move/**` and `test/mini_apps/move/**`.
- Every step ends with a PR comment: files changed, test count, anything not done.
