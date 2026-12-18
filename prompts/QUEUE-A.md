# Agent A queue (Habits, Wins, Visual Timer)

Read `prompts/000-master.md` first. Then do these in order. One PR open at a time.

1. `025` and `011` — DONE (PR #27).
2. `012` — DONE (PR #44).
3. `013` — DONE (PR #45).
4. `014` — low-energy mode (Habits). Start now.
5. `015` — restart without shame (Habits).
6. `016` — routine builder, then gift a day (Habits, two PRs).
7. `026` — Wins accessibility pass. Wins was Agent C's; you now own `lib/mini_apps/wins/**` and `test/mini_apps/wins/**`.
8. `028` — Visual Timer spoken time labels. You now own `lib/mini_apps/visual_timer/**` and `test/mini_apps/visual_timer/**`.
9. `029` — end-to-end flow tests (new files in `test/flows/` only).
10. `030` — F-Droid metadata and store text (text files only).
11. `031` — Visual Timer end-of-timer sound and vibration.
12. `032` — Move accessibility pass (UI and tests only).

Rules for every step:
- `git fetch origin main` and branch from `origin/main` before starting a step.
- Open the next step from the latest `origin/main` as soon as the previous PR is merged by Claude. Claude merges in batches. If a PR is waiting, you may fix review comments on it, nothing else.
- Never force push. Never push to `main`. Never edit `pubspec.yaml`.
- Only the folders listed in each step.
- Every step ends with a PR comment: files changed, test count, anything not done.
