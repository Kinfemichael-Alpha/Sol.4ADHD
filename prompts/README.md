# Prompts

Each task file is self-contained. Read `000-master.md` first, then your task file. The task number shows the order.

## Files

### Done or in review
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

### v1.2 backlog — new mini apps (Agent E)
- `011` — Routines (morning/evening steps).
- `012` — Wind Down (bedtime checklist and countdown).
- `013` — Weekly Review (5-minute guided review).
- `014` — Decision Helper (offline random pick).
- `015` — Chore Sprint (short chore + timer).
- `016` — Time Anchor (next event countdown).
- `017` — Waitlist (cooling-off for impulse buys).
- `018` — Reset: guided breathing (extends Reset).
- `029` — Template packs for First Step and Routines.
- `031` — Printable weekly review export.

### v1.2 backlog — shared features (Agent D)
- `019` — Backup and restore (JSON via clipboard).
- `020` — Universal "Send to..." handoffs.
- `021` — Global quick capture.
- `022` — Momentum (streak-free weekly view).
- `023` — Accessibility and comfort settings.
- `024` — Pause mode.
- `025` — Local content search.
- `026` — Data versioning and migrations.
- `028` — Encrypted backup file (Pro).
- `030` — Themes and icon packs.

### v1.2 backlog — Android (Agent F)
- `027` — Android home-screen widgets.

## File ownership

| Identity | Task | May change only |
|---|---|---|
| Agent A (Freebuff) | 006 | `lib/mini_apps/habits/**`, `test/mini_apps/habits/**` |
| Agent B | 007 | `lib/mini_apps/move/**`, `test/mini_apps/move/**` |
| Agent C | 010 | `lib/mini_apps/wins/**`, `test/mini_apps/wins/**` |
| Agent D | 019–026, 028, 030 | the shared paths listed in each task file |
| Agent E | 011–018, 029, 031 | the mini app paths listed in each task file |
| Agent F | 027 | `android/**`, `lib/features/widgets/**`, `test/features/widgets/**`, plus owner-approved `pubspec.yaml` |
| Claude (reviewer) | review, ROADMAP, registration, docs, merge | everything else |

Shared files (`installed_mini_apps.dart`, `mini_app_category.dart`, `ROADMAP.md`, `README.md`, `ARCHITECTURE.md`, `pubspec.yaml`, `lib/core/**`, `lib/app/**`) are changed by Claude only.

**Exception:** when a v1.2 task file explicitly lists a shared path under "Files you may change", that list wins for that task only. Do not edit any other shared file.

## Sequencing
The v1.2 tasks build on the v1.1 mini apps (Focus Session, Body Doubling, Today, Bills, Reset). Merge v1.1 before starting `011`. Tasks 011-018 run in order because each one reuses the pattern of the previous app. Shared tasks 019-026 also run in order. `027` needs `026`. `028` needs `019` and the Pro gate. `029` needs `011`. `031` needs `013`.
