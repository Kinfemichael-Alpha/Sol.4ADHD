# Prompts

Each task file is self-contained. Read `000-master.md` first, then your task file. The task number shows the order.

## Files
- `000-master.md` — rules for every agent. Read first.
- `001` — Reminders notifications (done).
- `002` — `material.dart` migration (done, PR #4).
- `003` — app icon and release signing (not started; keystore needs the owner).
- `004` — Move push-up camera prototype (later; see H4).
- `005` — audit fixes (done, PR #5).
- `006` — H1 Habits review fixes (Agent A, PR #7).
- `007` — H3 Move manual counter (Agent B, PR #8).
- `008` — H2 Daily check-in (Agent A, after PR #7 is merged).
- `009` — H4 Move camera counter prototype (Agent B, after PR #8 is merged).
- `010` — Wins: daily wins journal (Agent C, new folder only).
- `011` — Habits: undo (Agent A, ROADMAP 4.2.3 for Habits).
- `012` — Habits: kind streaks, skipped marker (Agent A, 4.1.8, 4.1.9).
- `013` — Habits: edit and delete (Agent A, 4.1.10).
- `014` — Habits: low-energy mode (Agent A, 4.3.2).
- `015` — Habits: restart without shame (Agent A, 4.3.3).
- `016` — Habits: routine builder, then gift a day (Agent A, 4.3.10 and 4.3.17).

- `017` — Move: plank timer in the background (Agent B, 4.1.11).
- `018` — Move: just start 2-minute timer (Agent B, 4.3.1).
- `019` — Move: silent focus timer (Agent B, 4.3.7).
- `020` — Move: form tips, then personal bests (Agent B, 4.3.15, 4.3.16).
- `021` — Move: end-of-plank cue (Agent B, 4.1.14 Move part).
- `022` — Move: camera counter prepared behind PoseSource, no packages (Agent B, 4.1.12 prep).
- `023` — Move: spoken time labels (Agent B, 4.3.9 Move part).
- `024` — Move: body doubling timeline, no audio yet (Agent B, 4.3.8).
- `028` — Visual Timer: spoken time labels (Agent A, 4.3.9 Visual Timer part; takes over from retired Agent C).
- `027` — Move: store the date with each session, needed by Weekly review (Agent B, after `024`).

- `026` — Wins: accessibility pass (Agent C, ROADMAP 4.1.15 Wins part). Agent C may start now; it does not depend on A or B.
- `025` — Habits undo PR #27: merge main and resolve the import conflict (Agent A, first priority).

Agent A: do `025` first, then `011` to `016` in order, one PR each, and wait for the previous PR to merge before starting the next.
Agent B: do `017` to `024` in order, one PR each, the same way. Agent B must never edit `pubspec.yaml`; packages and audio are added by Claude.

## File ownership

| Identity | Task | May change only |
|---|---|---|
| Agent A (Freebuff) | 006 | `lib/mini_apps/habits/**`, `test/mini_apps/habits/**` |
| Agent B | 007 | `lib/mini_apps/move/**`, `test/mini_apps/move/**` |
| Agent C | 010 | `lib/mini_apps/wins/**`, `test/mini_apps/wins/**` |
| Claude (reviewer) | review, ROADMAP, registration, docs, merge | everything else |

Shared files (`installed_mini_apps.dart`, `mini_app_category.dart`, `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `pubspec.yaml`, `lib/core/**`, `lib/app/**`) are changed by Claude only.


## Queues

- Agent A: `prompts/QUEUE-A.md` (Habits, Wins, Visual Timer; Agent C is retired and its items moved to A)
- Agent B: `prompts/QUEUE-B.md`
