# Agent A queue (Habits)

Read `prompts/000-master.md` first. Then do these in order. One PR open at a time.

1. `025` — resolve PR #27 conflict by merging main (no rebase, no force push). Start now.
2. `011` — Habits undo. Start only after PR #27 (025) is merged; then branch from the new `origin/main`.
3. `012` — kind streaks.
4. `013` — edit and delete.
5. `014` — low-energy mode.
6. `015` — restart without shame.
7. `016` — routine builder, then gift a day (two PRs).

Rules for every step:
- `git fetch origin main` and branch from `origin/main` before starting a step.
- Start the next step only after the previous PR is merged by Claude. If a PR is waiting, you may fix review comments on it, nothing else.
- Never force push. Never push to `main`.
- Only files under `lib/mini_apps/habits/**` and `test/mini_apps/habits/**`.
- Every step ends with a PR comment: files changed, test count, anything not done.
