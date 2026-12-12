# 001 — Reminders ማሳወቂያዎችን ማጠንከር

## ዓላማ
`lib/mini_apps/reminders/` ያለው ማስታወሻ በአንድሮይድ ስልክ ላይ በትክክለኛው ሰዓት እንዲደርስ፣ ቁልፎቹ (Done / Snooze 10 min / Tomorrow) ያለ መተግበሪያ መክፈት እንዲሠሩ።

## ቅድመ ሁኔታ
ቅርንጫፍ `feat/reminders-fix` ከ `main` ላይ ይፈጠር።

## ሥራዎች (በዚህ ቅደም ተከተል)

1. `lib/mini_apps/reminders/data/local_notification_scheduler.dart`፦ `zonedSchedule` አሁን `tz.UTC` ይጠቀማል። ወደ የአካባቢ ሰዓት (`timezone` + `flutter_timezone` ወይም `tz.local`) ይቀየር።
2. `android/app/src/main/AndroidManifest.xml`፦ ፈቃዶቹ እና receiverዎቹ `flutter_local_notifications` ሰነድ እንደሚለው መሆናቸውን ያረጋግጥ።
3. `android/app/build.gradle.kts`፦ `coreLibraryDesugaring` ስሪቱ ከ plugin ሰነድ ጋር የሚጣጣም መሆኑን ያረጋግጥ።
4. `lib/mini_apps/reminders/ui/screens/reminders_screen.dart`፦ ማሳወቂያ ፈቃድ ካልተሰጠ `PermissionBanner` መታየቱን አረጋግጥ።
5. `test/reminders_test.dart`፦ ለ`buildPings` እና `applyAction` አዲስ ፈተና ጨምር (የ tz ለውጡን ጨምሮ)።

## ያልተፈቀደ
- አዲስ mini app መጨመር
- `main` ላይ push
- ማንኛውም API ቁልፍ በኮድ ውስጥ

## ማረጋገጫ
CI ሙሉ በሙሉ ያልፋል፤ የ APK Release ደረጃ ይሠራል።
