# 007 — H3: Move በእጅ ቆጣሪ

## ማንነትህ
አንተ **Agent B** ነህ። የምትሠራው **`lib/mini_apps/move/` አቃፊ ብቻ** ነው። Agent A (H1 ማስተካከያዎች) ሌላ አቃፊ ላይ ይሠራል፤ አትንካው።

## የምትነካቸው ፋይሎች (ብቻ)
- `lib/mini_apps/move/**` (አዲስ)
- `test/mini_apps/move/**` (አዲስ)

## የማትነካቸው ፋይሎች (በፍጹም)
- `lib/app/**`፣ `lib/core/**`፣ `lib/mini_apps/habits/**`
- `ROADMAP.md`፣ `README.md`፣ `ARCHITECTURE.md`፣ `BLUEPRINT.md`
- `prompts/**`
- `.github/**`፣ `pubspec.yaml`፣ `android/**`

**የመመዝገቢያ መስመር** (`installed_mini_apps.dart`) **አትጨምር**። ያ የኔ ሥራ ነው። ሥራህ ሲጠናቀቅ `moveMiniApp` ወደ `lib/mini_apps/move/move_mini_app.dart` ውስጥ **የመጨረሻ ተለዋዋጭ** አድርገህ አስቀምጥ፤ እኔ አስገባዋለሁ።

## ቅርንጫፍ እና PR
- ቅርንጫፍ `feat/h3-move-manual` ከ `origin/main` ላይ።
- PR ርዕስ፦ `H3: Move manual counter`።
- PR መግለጫ፦ የተቀየሩ ፋይሎች፣ የፈተና ውጤት፣ ያልተሠራ ነገር።

## ህጎች
- እያንዳንዱ Dart ፋይል ≤ 120 መስመር።
- Import፦ `core/` እና የራስህ አቃፊ ብቻ። ሌላ mini app አታስገባ።
- ሎጂክ (`logic/`) ከ Flutter UI ተለይቶ ይሞከራል።
- UI ጽሑፍ **እንግሊዝኛ ብቻ**።
- ኔትወርክ፣ AI፣ analytics፣ ማስታወቂያ፣ ካሜራ **የለም** (H4 ነው)።
- ምስጢር በኮድ ውስጥ የለም።

## ሥራ
1. **ሞዴል (`logic/move_session.dart`)**፦ ልምምድ (push-up፣ squat፣ plank) እና ግብ (ብዛት ወይም ደቂቃ)። ሁኔታዎች፦ `idle`፣ `running`፣ `finished`።
2. **ቆጣሪ (`logic/move_counter.dart`)**፦ ብዛት ላይ `increment()`፣ `undo()`፣ ዜሮ ወደ ታች አይወርድም። ደቂቃ ላይ ጊዜ ቆጣሪ ያለ `DateTime.now()` ጥሪ፣ `clock` በኩል።
3. **ማከማቻ (`data/move_repository.dart`)**፦ ያለፈውን ክፍለ ጊዜ ብዛት ብቻ `KeyValueStore` ላይ አስቀምጥ። ቁልፎች `move.history`።
4. **UI (`ui/screens/move_screen.dart` + widgets)**፦ ልምምድ ምረጥ፣ ግብ አስገባ፣ "+1" አዝራር፣ "Undo"፣ "Finish"። ሲጨርስ "Well done" የሚል ማጠቃለያ።
5. **ከ Habits ጋር ግንኙነት** ቀጥታ import **የለም**። ሲጨርስ `AppScope.of(context).inbox.send(MiniAppHandoff(fromId: 'move', toId: 'habits', payload: 'push-up'))` ብቻ።
6. **ሙከራዎች**፦ ቆጣሪው (ጨምር፣ undo፣ ከዜሮ በታች አይሄድም)፣ ታሪክ ይቀመጣል፣ ክፍለ ጊዜ ሲጨርስ ሁኔታው `finished` ነው።

## ማረጋገጫ
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- CI ✅ በPR ላይ።

## ሪፖርት (በእንግሊዝኛ)
- የተቀየሩ ፋይሎች ዝርዝር (ሁሉም በ`lib/mini_apps/move/` ወይም `test/mini_apps/move/` ውስጥ መሆን አለባቸው)።
- ፈተናዎች ብዛት።
- `moveMiniApp` ተለዋዋጭ የት እንዳለ።
