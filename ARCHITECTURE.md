# Solnest የኮድ አደረጃጀት

ዋናው ደንብ፦ **እጅግ የተከፋፈለ ኮድ።** ብልሽት ሲኖር የትኛው ፋይል እንደሆነ ወዲያው መታወቅ አለበት።

## 1. ደንቦች

1. አንድ ፋይል፣ አንድ ሥራ (አንድ class ወይም widget)
2. ፋይል ከ120 መስመር ከበለጠ እንከፍለዋለን
3. ፋይሎች ብዛት አያሳስበንም፣ ግን ስማቸው ሥራቸውን በግልጽ መናገር አለበት
4. **አንድ mini app ሌላ mini appን አያስመጣም (import አያደርግም)።** የጋራ ነገር `core/` ውስጥ ይገባል
5. እያንዳንዱ mini app ከውጭ የሚታይበት አንድ መግቢያ ፋይል ብቻ አለው
6. የ `test/` አቃፊዎች የ `lib/` አቃፊዎችን ይከተላሉ

## 2. የ import አቅጣጫ

| አቃፊ | ማስመጣት የሚችለው |
|---|---|
| `app/` | `features/`፣ `mini_apps/`፣ `core/` |
| `features/` | `core/` |
| `mini_apps/<ስም>/` | `core/` እና የራሱን ፋይሎች |
| `core/` | `core/` ብቻ |

`main.dart` የሚያስነሳው `app/`ን ብቻ ነው።

mini appዎች መረጃ ሲለዋወጡ (ለምሳሌ Brain Dump → First Step) በ `core/mini_app/` ውስጥ ባለ የጋራ ውል በኩል ነው።

## 3. የአቃፊ አወቃቀር

```
lib/
├── main.dart
├── app/
│   ├── solnest_app.dart
│   ├── routes.dart
│   └── installed_mini_apps.dart
├── core/
│   ├── mini_app/
│   │   ├── mini_app.dart
│   │   ├── mini_app_category.dart
│   │   ├── mini_app_registry.dart
│   │   └── mini_app_handoff.dart
│   ├── storage/
│   ├── theme/
│   │   ├── colors.dart
│   │   ├── typography.dart
│   │   ├── spacing.dart
│   │   ├── light_theme.dart
│   │   └── dark_theme.dart
│   └── widgets/
├── features/
│   ├── onboarding/
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── widgets/
│   └── library/
└── mini_apps/
    ├── brain_dump/
    │   ├── brain_dump_mini_app.dart
    │   ├── data/
    │   ├── logic/
    │   └── ui/
    │       ├── screens/
    │       └── widgets/
    ├── habits/
    │   ├── habits_mini_app.dart
    │   ├── data/
    │   ├── logic/
    │   └── ui/
    │       ├── screens/
    │       └── widgets/
    ├── reminders/
    │   ├── reminders_mini_app.dart
    │   ├── data/
    │   ├── logic/
    │   └── ui/
    │       ├── screens/
    │       └── widgets/
    ├── visual_timer/
    └── first_step/
```

## 4. ደንቡን ማስከበር

GitHub Actions በእያንዳንዱ ለውጥ ላይ የሚከተሉትን በራስ-ሰር ይፈትሻል፦

- የ import አቅጣጫ አለመጣሱን
- የፋይል ርዝመት ገደብን
- ኮዱ መተንተኑንና (analyze) ሙከራዎቹ ማለፋቸውን
