# 014 — Habits: low-energy mode (ROADMAP 4.3.2)

## Identity
You are **Agent A**. You work only on the Habits files.

## Start condition
Start after `013` is merged. Branch `feat/habits-low-energy` from `origin/main`.

## Purpose
On a low-energy day, the user rates their energy 1 to 3. The Habits screen then shows only the "tiny" version of each habit. This is a self-report only. It is not a health check and must never say it diagnoses or treats anything.

## Files you may change
- `lib/mini_apps/habits/**`
- `test/mini_apps/habits/**`

## Tasks
1. Add a daily energy choice (1 low, 2 medium, 3 high, or not set) stored per day.
2. When energy is 1 to 3 (low/medium/low?) use this rule: energy 1 shows only tiny habits; energy 2 shows tiny and normal; energy 3 or not set shows all. Put this rule in a pure function in `logic/`.
3. The screen shows a short line: "Low-energy day: only the small steps are shown." Do not use the words "depression", "mental health", "treat", "diagnose".
4. Tests: rule for each energy level; not set shows all; the energy value is stored per day.

## Rules
- Every Dart file: 120 lines or fewer, including tests.
- Logic takes a clock; no `DateTime.now()` in logic.
- All UI text is English. No AI, no network, no analytics, no ads.
- Comments are allowed.

## Checks (all must pass)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos` — warnings fail CI.
- `flutter test`
- CI green.

## PR
Title: "Habits: low-energy mode (4.3.2)". Body: changed files, test counts, what is not done.
