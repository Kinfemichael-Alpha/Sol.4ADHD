# 000 — ዋናው መመሪያ (ሁሉም AI ይህን መጀመሪያ ያንብቡ)

## ምንጮች (ከመጀመርህ በፊት አንብብ)
1. `BLUEPRINT.md`፦ አላማ፣ ህጎች፣ እና **"የ Habits ቤተሰብ"** ክፍል (ዝርዝር ሥራው እዚያ ነው)።
2. `ROADMAP.md`፦ የትኛው ደረጃ እንደተጠናቀቀ።
3. `ARCHITECTURE.md`፦ የፋይል አወቃቀርና የ import ህጎች።
4. `prompts/README.md`፦ የሥራ ፍሰት ህጎች።

## ቅደም ተከተል
- በ `ROADMAP.md` ውስጥ ያልተጠናቀቀ **የመጀመሪያውን** H ደረጃ ምረጥ (H1 → H2 → H3 → H4 → H5)።
- ለዚያ ደረጃ የ`BLUEPRINT.md` ክፍሉን አንብብ፤ **ተቀባይነት (acceptance)** መመዘኛዎቹን ሁሉ አሟላ።
- አንድ ደረጃ ብቻ በአንድ PR ሥራ። ቀጣዩን ደረጃ በዚሁ PR ውስጥ አትጀምር።

## ቅርንጫፍ እና PR
- ቅርንጫፍ፦ `feat/<ደረጃ-ስም>` ከ `main` ላይ (ለምሳሌ `feat/h1-habits`)።
- `main` ላይ በቀጥታ push **የለም**።
- PR ሲከፈት ርዕሱ `H1: Habits core` ዓይነት ይሁን።
- ከ PR መግለጫ ውስጥ፦ ምን እንደተሠራ፣ ምን ፈተና እንዳለፈ፣ ያልተሠራ ነገር።

## ቴክኒካዊ ህጎች
- ሁሉም Dart ፋይሎች ≤ 120 መስመር።
- Import አቅጣጫ `ARCHITECTURE.md` እንደሚለው። mini app ሌላ mini app አያስገባም፤ ግንኙነቱ `HandoffInbox` ብቻ።
- ሎጂክ (`logic/`) ከ Flutter UI ተለይቶ ይሞከራል።
- የእንግሊዝኛ ጽሑፍ ብቻ በ UI ውስጥ።
- ምስጢሮች (passwords፣ keys) በኮድ ወይም ሰነድ ውስጥ **የሉም**።
- አስተያየት (comment) መጨመር ይፈቀዳል።

## ማረጋገጫ ከመክፈትህ በፊት (ሁሉም ማለፍ አለባቸው)
- `dart run tool/check_architecture.dart`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- `flutter build apk --release` (CI)

## ሪፖርት (በእንግሊዝኛ፣ ከ PR መግለጫ ጋር)
- የተቀየሩ ፋይሎች ዝርዝር።
- የትኞቹ ፈተናዎች አለፉ።
- ያልተሠራ ወይም ያልተረጋገጠ ነገር።
