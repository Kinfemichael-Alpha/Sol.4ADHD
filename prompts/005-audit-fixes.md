# 005 — ኦዲት ማስተካከያዎች (Reminders፣ CI፣ ሙከራዎች)

## ዓላማ
ከ `main` (commit `4c49d4b`) ኦዲት የተገኙ ክፍተቶችን ማስተካከል። ይህ **የመጀመሪያው ቅድሚያ** ነው፤ H1 ከመጀመሩ በፊት ይጠናቀቃል።

## ቅድመ ሁኔታ
- ቅርንጫፍ `feat/audit-fixes` ከ `main` ላይ።
- `feat/material-update` (PR #4) ገና merge አልተደረገም። **ይህን ሥራ አትንካ** እና ከዚያ ቅርንጫፍ ጋር አትቀላቅለው።

## ሥራዎች (በዚህ ቅደም ተከተል)

1. **Release ለ `main` ብቻ።** `.github/workflows/android.yml` ውስጥ "Publish APK as a release" ደረጃ አሁን `github.event_name == 'push'` ብቻ ይላል፤ ይህ በማንኛውም ቅርንጫፍ ላይ `latest-apk` ይተካል። ወደ `if: github.event_name == 'push' && github.ref == 'refs/heads/main'` ቀይር።

2. **ማሳወቂያ ምላሽ ከመተግበሪያው ሲመለስ ዝርዝሩን አድስ።** `lib/mini_apps/reminders/logic/reminders_controller.dart`፦ መተግበሪያው ወደ ፊት ሲመጣ (`AppLifecycleState.resumed`) `load()` ይደረግ። ይህ ከማሳወቂያ ቁልፍ የተቀየረውን ዝርዝር ያሳያል። `WidgetsBindingObserver` በ `reminders_screen.dart` ውስጥ ጨምር፤ ፋይሎቹ ከ120 መስመር እንዳይበልጡ።

3. **`ReminderRepository.load` ድርብ decode አስወግድ።** `lib/mini_apps/reminders/data/reminder_repository.dart`፦ እያንዳንዱን ንጥል አንድ ጊዜ decode አድርግ (`whereType` ወይም ለ loop ተለዋዋጭ)።

4. **Hand-off ሙከራዎች።** `test/` ውስጥ አዲስ ፈተና ጨምር፦
   - Brain Dump ላይ "Remind me" ሲጫን `HandoffInbox` ለ `reminders` ጽሑፉን ይልካል።
   - First Step ላይ "Remind me later" ሲጫን ለ `reminders` የአሁኑን እርምጃ ይልካል።
   - ሁለቱም `app_flow_test.dart` ወይም `mini_apps_test.dart` ውስጥ በ `pumpWidget` ይሞከሩ።

5. **የሙከራ ፋይሎችን አደራጅ።** `test/reminders_test.dart` እና `test/mini_apps/reminders/logic/reminder_actions_test.dart` ሁለቱም የ reminders ሎጂክ ይሞክራሉ። ወደ `test/mini_apps/reminders/` ስር አንድ ቦታ አምጣ፣ ድግግሞሹን አስወግድ። የፈተናዎቹ ብዛት **አይቀንስም**።

6. **ሰነዶች።** `ARCHITECTURE.md` ውስጥ የ `reminders` አቃፊ ዝርዝር ጨምር (ከ`lib/mini_apps/brain_dump` ጋር ተመሳሳይ ዓይነት)። `README.md` ውስጥ የ mini appዎች ዝርዝር ያዘምን (Reminders ተጨምሯል)።

7. **የመስመር ገደብ ፍተሻ።** `git ls-files 'lib/*.dart' 'test/*.dart'` ላይ እያንዳንዱ ፋይል ≤ 120 መስመር መሆኑን አረጋግጥ።

## ያልተፈቀደ
- ማንኛውንም የ H1–H5 ሥራ መጀመር
- `feat/material-update` ላይ ለውጥ
- `main` ላይ በቀጥታ push

## ማረጋገጫ
- `dart run tool/check_architecture.dart` ያልፋል።
- `flutter analyze --no-fatal-infos` ያልፋል።
- `flutter test` ያልፋል (ቁጥሩ ≥ ቀድሞው)።
- CI ያልፋል። Release ደረጃው በዚህ ቅርንጫፍ ላይ **አይሮጥም** (main ብቻ)።

## ሪፖርት (በእንግሊዝኛ)
- የተቀየሩ ፋይሎች ዝርዝር።
- የፈተናዎች ብዛት ከ እና ወደ።
- የደረጃ 1 ለውጥ ከ CI ማረጋገጫ ጋር።
