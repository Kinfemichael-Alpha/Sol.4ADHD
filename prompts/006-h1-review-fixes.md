# 006 — H1 Habits ግምገማ ማስተካከያዎች

## ዓላማ
PR #7 (`feat/h1-habits`) ላይ ያሉትን ክፍተቶች ማስተካከል፤ H1 ሙሉ ሆኖ merge እንዲደረግ።

## ቅድመ ሁኔታ
- ቅርንጫፍ `feat/h1-habits` ላይ ቀጥታ ለውጥ አድርግ (አዲስ PR አትክፈት)።
- ህጎቹ `prompts/000-master.md` ላይ ናቸው።

## ሥራዎች

1. **ዝርዝሩ ከ resume በኋላ እንዲታደስ።** `lib/mini_apps/habits/ui/screens/habits_screen.dart`፦ `WidgetsBindingObserver` ጨምር፤ `resumed` ላይ `controller.load()` ይጠራ። (ይህ በ Reminders ውስጥ የተደረገውን ይከተላል።)

2. **Log ሲጫን ማደስ።** `lib/mini_apps/habits/data/habit_repository.dart`፦ `loadLog()` ላይ `await _store.refresh();` ጨምር፤ `loadItems()` ጋር ተመሳሳይ ይሁን።

3. **ድግግሞሽ አስወግድ።** `lib/mini_apps/habits/logic/habits_controller.dart`፦ `addHabit` የ `add` መጠቅለያ ነው። ጥሪዎቹን ወደ `add` ቀይር እና `addHabit`ን አስወግድ። `_newId` ን ከ `add` በኋላ ወደ ቀላል ቦታ አንቀሳቅስ።

4. **ሙከራዎች ጨምር** (`test/mini_apps/habits/habits_test.dart`)፦
   - Streak ሲቋረጥ (አንድ ቀን ቢቀር፣ ያለ freeze) ወደ 0 ይወርዳል።
   - Freeze የሳምንት ድንበር፦ ሰኞ ላይ የተጠቀምከው freeze ሌላ ሳምንት ላይ እንደገና ይፈቀዳል።
   - "tiny" ምልክት ለ streak ይቆጠራል።
   - `markDone` ለአንድ ቀን ሁለት ጊዜ ቢጠራ ግቤቱ **አንድ** ብቻ ይቀራል።
   - ሁሉም ሙከራዎች **ያለ `DateTime.now()`** ጥሪ ይሁኑ (`clock` በኩል)።

5. **ጽሑፎች እንግሊዝኛ ብቻ** መሆናቸውን አረጋግጥ (ከ`lib/mini_apps/habits` ውስጥ)።

## ያልተፈቀደ
- የ H2 ሥራ መጀመር
- `main` ላይ push
- AI፣ አውታረ መረብ፣ analytics፣ ማስታወቂያ

## ማረጋገጫ
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test` (ቁጥሩ ≥ ቀድሞው + አዳዲሶቹ)
- CI ✅
- ከዚያ `ROADMAP.md` ላይ H1 ✅ (አሁን ✅ ነው፤ እንዳለ ይቆይ)።

## ሪፖርት (በእንግሊዝኛ)
- የተቀየሩ ፋይሎች።
- የፈተናዎች ብዛት ከ እና ወደ።
