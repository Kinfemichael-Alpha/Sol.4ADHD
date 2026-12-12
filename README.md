# Solnest: ADHD Toolkit

A calm, modular Android app that helps people with ADHD get through the day, one small step at a time.

> **Status:** Early build. The app shell, settings and 12 mini apps work, tests run in CI, and every push builds an APK.

## The idea

Many productivity apps open with a wall of screens and settings. Solnest starts almost empty. You tell it what is hardest today, and it adds only the tool you need. Add more from the library when you want them, and ignore the rest.

## Tools

| Tool | What it does |
|---|---|
| First Step | Turn a heavy task into one small action |
| Visual Timer | See time passing |
| Brain Dump | Capture a thought before it is gone |
| Reminders | Time-based reminders with snooze |
| Habits | Build a daily habit with streaks |
| Move | Count movement, one rep at a time |
| Wins | Record three wins a day |
| Focus Session | Work and break cycles with one task at a time |
| Body Doubling | A virtual partner to start alongside |
| Today | Pick just three priorities for the day |
| Bills | Track recurring bills and due dates |
| Reset | An emotional check-in with affirmations |

## Principles

- One screen, one next action
- No guilt: missing a day never costs you anything
- Calm design, no ads

## Make it yours

- Choose light, dark, or system theme; Solnest remembers it
- Search the tool library when you have many tools
- Replay the welcome setup from Settings without losing installed tools

## Checks

CI runs the architecture checks, `flutter analyze`, `flutter test`, and builds a release APK:

```sh
dart run tool/check_architecture.dart
flutter analyze --no-fatal-infos
flutter test
flutter build apk --release
```

## Documents

- [BLUEPRINT.md](BLUEPRINT.md): vision, product, technology and business plan (Amharic)
- [ROADMAP.md](ROADMAP.md): phases and progress (Amharic)
- [ARCHITECTURE.md](ARCHITECTURE.md): code structure and rules (Amharic)

## Important

Solnest is a self-help tool, not a medical device. It does not diagnose, treat or cure ADHD, and it does not replace professional care.
