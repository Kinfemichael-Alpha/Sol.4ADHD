# ትዕዛዞች (Prompts)

ይህ አቃፊ ለሌላው AI የሚሰጡ ትዕዛዞችን ይይዛል። እያንዳንዱ ትዕዛዝ ራሱን የቻለ ፋይል ነው፤ ቁጥሩ የሚሠራበትን ቅደም ተከተል ያሳያል።

## ሁሉም ትዕዛዝ የሚከተለው ህግ አለው

1. ሥራው በ `feat/<ስም>` ቅርንጫፍ ላይ ይሠራል፤ `main` ላይ በቀጥታ አይደለም።
2. የፋይል ገደብ፦ ከ120 መስመር አይበልጥም።
3. import አቅጣጫ፦ `ARCHITECTURE.md` ላይ እንደተጻፈው። mini app ሌላ mini app አያስገባም።
4. አስተያየት (comment) መጨመር ለሥራው ይፈቀዳል።
5. ለውጡ `dart run tool/check_architecture.dart`፣ `flutter analyze --no-fatal-infos` እና `flutter test` ማለፍ አለበት።
6. ማጠቃለያ፦ የተቀየሩ ፋይሎች ዝርዝር እና ምን እንደተደረገ፣ ያልተሠራ ነገር ካለም በግልጽ።

## የሥራ ፍሰት

- ትዕዛዙን ያዘጋጃል፦ ሁለተኛው ረዳት (Claude)
- ኮዱን ይጽፋል እና push ያደርጋል፦ የአካባቢ AI
- CI ያረጋግጣል፣ ዲፍን ይገመግማል፣ ሲያልፍ merge ይደረጋል፦ Claude

## ትዕዛዞች

- `001-reminders-notifications.md`፦ ማሳወቂያዎች በስልክ ላይ በትክክል እንዲሠሩ
- `002-material-migration.md`፦ `material.dart` ማዘመን እና analyze ዜሮ ማድረግ
- `003-app-icon-and-signing.md`፦ የአፕ አዶ እና የ release ፊርማ
- `004-move-pushup-prototype.md`፦ ስፖርት ቆጣሪ ፕሮቶታይፕ (ካሜራ፣ በስልክ ላይ ብቻ)
- `005-audit-fixes.md`፦ ኦዲት ማስተካከያዎች (ቅድሚያ፣ H1 ከመጀመሩ በፊት)
- `006-h1-review-fixes.md`፦ H1 Habits ግምገማ ማስተካከያዎች (በ `feat/h1-habits` ላይ)
- `007-h3-move-manual.md`፦ H3 Move በእጅ ቆጣሪ (Agent B)
- (ቀጣዮች እዚህ ይጨመራሉ)

## የፋይል ባለቤትነት (ማንነቶች)

| ማንነት | ሥራ | የሚነካው ብቻ |
|---|---|---|
| **Agent A** (Freebuff) | H1 ማስተካከያ (006) | `lib/mini_apps/habits/**`፣ `test/mini_apps/habits/**` |
| **Agent B** | H3 Move (007) | `lib/mini_apps/move/**`፣ `test/mini_apps/move/**` |
| **Claude** (ገምጋሚ) | ግምገማ፣ ROADMAP፣ መመዝገቢያ፣ ሰነዶች፣ merge | ሁሉም የጋራ ፋይሎች |

ህግ፦ የጋራ ፋይል (`installed_mini_apps.dart`፣ `mini_app_category.dart`፣ `ROADMAP.md`፣ `README.md`፣ `ARCHITECTURE.md`፣ `pubspec.yaml`፣ `lib/core/**`، `lib/app/**`) **Agent A ወይም B አይነኩም**።

