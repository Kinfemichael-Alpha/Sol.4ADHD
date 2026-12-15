# Agent A queue (Habits)

Read `prompts/000-master.md` first. Then do these in order. One PR open at a time.

1. `025` and `011` — DONE (PR #27 merged to main).
3. `012` — kind streaks. DONE (PR #44).
4. `013` — edit and delete. DONE (PR #45).
5. `014` — low-energy mode.
6. `015` — restart without shame.
7. `016` — routine builder, then gift a day (two PRs).

Rules for every step:
- `git fetch origin main` and branch from `origin/main` before starting a step.
- Open the next step from the latest `origin/main` as soon as the previous PR is merged by Claude. Claude merges in batches. If a PR is waiting, you may fix review comments on it, nothing else.
- Never force push. Never push to `main`.
- Only files under `lib/mini_apps/habits/**` and `test/mini_apps/habits/**`.
- Every step ends with a PR comment: files changed, test count, anything not done.
