# Solnest ሮድማፕ

አንድ ምዕራፍ ሳይጠናቀቅ ወደ ቀጣዩ አንሄድም።

## የሥራ ዕቅድ (ቀጣይ ደረጃዎች፣ በቅደም ተከተል)

1. **መጫን ማስተካከል፦** APK በቀጥታ የ Release ማውረጃ ሆኖ ይወጣል (zip አይደለም)፤ የስልክህን ስህተት መሠረት አድርገን እናስተካክላለን።
2. **ማረጋገጥ፦** ራሳችን 3 ቀን እንጠቀማለን፤ ማሳወቂያ በጊዜው ይድረስ፣ ባትሪ ማሻሻያ አይገድለው።
3. **ጥራት፦** `material.dart` ማዘመን፣ የአፕ አዶ፣ እውነተኛ release ፊርማ (keystore)።
4. **Move፦** ዕቅድ፣ ከዚያ ካሜራ ላይ የ push-up ቆጠራ ምሳሌ (prototype)።
6. **ምዝገባና Pro ክፍያ**፣ ከዚያ Closed test።

## ምዕራፍ 0፦ ዕቅድ

- [x] ሪፖ መክፈት
- [x] README፣ BLUEPRINT፣ ROADMAP
- [x] Flutter፣ ያለ ምዝገባ መጀመር፣ v1 ሦስት mini app
- [x] የኮድ አደረጃጀት ደንብ (ARCHITECTURE.md)
- [ ] Gumroad መለያና የባንክ ሂሳብ ማረጋገጥ
- [ ] Google Play developer መለያ ($25 አንድ ጊዜ፣ ዓለም አቀፍ ካርድ)

**ማስታወሻ፦** ዲዛይን ከክፍያ ማረጋገጫው ጎን ለጎን ሊጀመር ይችላል። ክፍያ መቀበያው ከምዕራፍ 2 በፊት መረጋገጥ አለበት።

## ምዕራፍ 1፦ ዲዛይን (ተቀባይነት አግኝቷል)

[የንድፍ ሸራ](https://claude.ai/artifact/94ym3cAFHU59f6WNGhMagn)

- [x] ስም፦ Solnest: ADHD Toolkit
- [ ] ቀለም፣ አዶና ፊደል ማጽደቅ
- [ ] የ "ቤት"፣ Library እና የሦስቱ mini app ገጾችን ንድፍ ማጽደቅ
- [ ] የ Solnest ስምን trademark እና domain ማረጋገጥ

**ተጠናቀቀ፦** ንድፉን አይተህ ስትቀበል

## ምዕራፍ 2፦ መሠረት (አሁን ያለንበት)

- [x] Flutter ፕሮጀክት በ ARCHITECTURE.md አወቃቀር
- [x] ቤቱ (shell)፣ Welcome፣ Library፣ mini app መጨመርና ማስወገድ
- [x] Theme (light እና dark)፣ የመረጃ ማስቀመጫ
- [x] GitHub Actions APK ግንባታ (analyze እና ሙከራዎች ያልፋሉ)
- [x] የ import አቅጣጫና የፋይል ርዝመት ራስ-ሰር ፍተሻ
- [ ] APK በስልክህ ሞክሮ ግብረመልስ
- [x] Lexend ፊደልን ማካተት
- [ ] `android/` አቃፊን በሪፖው ውስጥ ማስቀመጥ (አሁን በ CI ይፈጠራል)

**ተጠናቀቀ፦** ባዶው ቤት በስልክህ ሲሠራ

## ምዕራፍ 3፦ የመጀመሪያ mini appዎች (አሁን ያለንበት)

- [x] Brain Dump (ማስቀመጥ፣ መሰረዝ፣ ወደ First Step መላክ)
- [x] Visual Timer (5፣ 15፣ 25 ደቂቃ፣ የሚቀንስ ፀሐይ)
- [x] First Step (ያለ AI፦ ራስህ ትንንሽ እርምጃዎችን ትጨምራለህ)
- [x] Reminders (በጊዜ የተቀመጠ ማስታወሻ፣ ደረጃ በደረጃ የሚደጋገም፣ Done / Snooze 10 ደቂቃ / ነገ፣ ከ Brain Dump እና ከ First Step መላክ)
- [x] ዕለታዊ "ዛሬ የምትሠራው ትንሽ እርምጃ" ካርድ በቤት ገጽ (ከ First Step፣ ያለ AI)
- [x] ሳምንታዊ ግምገማ በአንድ ቀላል ዓረፍተ ነገር (ያለ ንጽጽር፣ ዝቅተኛ ሳምንትን አይፈርድም)
- [ ] APK በስልክህ ሞክሮ ግብረመልስ

**ተጠናቀቀ፦** አራቱም በየቀኑ መጠቀም በሚያስችል ደረጃ ሲሠሩ

## ምዕራፍ 3.5፦ Habits ቤተሰብ (BLUEPRINT ውስጥ ዝርዝሩ አለ)

- [x] H1 Habits (ልምድ፣ streak፣ freeze በሳምንት 1)
- [x] H2 ጠዋት/ማታ check-in ከ Reminders ጋር
- [x] H3 Move በእጅ ቆጣሪ
- [x] H4 Move ካሜራ (ፕሮቶታይፕ፣ በስልክ ላይ ብቻ)
- [ ] H5 F-Droid ዝግጅት
- [x] Wins (ዕለታዊ ስኬት መዝገብ፣ 3 በቀን፣ የ7 ቀን እይታ)

**ተጠናቀቀ፦** H1–H3 በየቀኑ ሲሠሩ

## ምዕራፍ 4፦ ማስተካከያዎችና ባህሪያት ዝርዝር (ሁሉም እዚህ ተካትተዋል)

ባለቤትነት፦ **A** = Agent A (Habits ብቻ)፣ **B** = Agent B (Move ብቻ)፣ **R** = Claude (ጋራ ፋይሎች፣ መሠረት፣ Settings፣ core)። **C** ለጊዜው አይሠራም።

### 4.1 ከአሁኑ አፕ መስተካከል ያለበት

**Reminders**
- [x] 4.1.1 ተመሳሳይ ማሳሰቢያ እንዳይደገም፤ ጽሑፍ ይለዋወጣል (R)
- [x] 4.1.2 የመጨረሻው ማሳሰቢያ ongoing ይሁን ወይም ዳግም ይታይ (R) — PR #76 (የመጨረሻው ማሳሰቢያ ongoing)
- [x] 4.1.3 ዝርዝሩ ላይ Delete አዝራር ይጨመር (`remove()` ቀድሞ አለ) (R)
- [x] 4.1.4 ማስታወሻ ማርትዕ (ጽሑፍና ሰዓት) (R)
- [x] 4.1.5 ID ግጭት ይወገድ፤ በሰከንድ ፈንታ ቆጣሪ (R)
- [x] 4.1.6 Exact alarm ከተከለከለ inexact ላይ ወድቆ ተጠቃሚ ይነገረው (R)
- [x] 4.1.7 ባትሪ ማሻሻያ መመሪያ ገጽ (ለ Xiaomi፣ Samsung ወዘተ) (R)

**Habits**
- [x] 4.1.8 Streak ሲቋረጥ ማፈር የለም፤ "ምርጥ streak" ይታያል፣ "ዛሬ እንደገና ጀምር" (A)
- [x] 4.1.9 "Missed" ቀይ ምልክት ወደ ገለልተኛ "skipped" ይቀየር (A)
- [x] 4.1.10 ልምድ ማርትዕ እና መሰረዝ UI (ካልተሠራ) (A)

**Move**
- [x] 4.1.11 Plank ቆጣሪ ወደ ዳራ ሲሄድ ባህሪ ተረጋግጦ ይስተካከል (B)
- [x] 4.1.12 H4 ካሜራ፦ ML Kit ጥቅል ይጨመር፤ ያለ ያ ቆጠራ አይሠራም (B፤ pubspec በR) — PR #71 (ML Kit push-up ቆጠራ፤ በስልክ ገና አልተፈተነም)

**በሁሉም ማያ ገጽ**
- [x] 4.1.13 Resume ላይ ማደስ በ Brain Dump፣ First Step፣ Visual Timer እና Wins (R፤ Wins ለ R፣ ሌሎቹ በ A/B ለየራሳቸው)
- [x] 4.1.14 Visual Timer መጨረሻ ላይ ድምፅና ንዝረት — Move PR #59፣ Visual Timer PR #80
- [x] 4.1.15 Accessibility፦ TalkBack መለያዎች፣ large font፣ reduce motion፣ contrast (R)
- [x] 4.1.16 Welcome ላይ Skip አማራጭ (R)
- [x] 4.1.17 የ120 መስመር ገደብ ለ `test/` ላይም ይፈተሽ (R፤ `tool/check_architecture.dart`)
- [ ] 4.1.18 Release APK በ release ቁልፍ መፈረም (ቀጣይ፣ keystore ያንተ ነው) (R)
- [x] 4.1.19 `allowBackup` እና ዳታ ወደ አዲስ ስልክ መመለስ ይፈተሽ (R)

### 4.2 መሠረት ሆኖ መፈጠር ያለበት

- [x] 4.2.1 **Settings ገጽ**፦ ማሳወቂያ ማብራት/ማጥፋት፣ ድምጽ/ንዝረት፣ ጨለማ ሁነታ፣ የግላዊነት መግለጫ (R)
- [x] 4.2.2 **Quiet hours**፦ ለምሳሌ 22:00–07:00 ማሳወቂያ የለም (R)
- [ ] 4.2.3 **Undo**፦ Done፣ Delete እና Remove ላይ ለ5 ሰከንድ "ቀልብስ" (R፤ ለ Habits A) — Reminders እና Habits ተሠርተዋል
- [x] 4.2.4 **Export / Import (JSON)**፦ ያለ አገልጋይ፣ ሁሉም ዳታ (R)
- [x] 4.2.5 **Core notification service**፦ scheduler ከ `mini_apps/reminders` ወደ `lib/core/` (R)። ይህ Habits (A) ማሳወቂያ እንዲልክ ያስችላል፤ mini apps አይተዋወቁም።
- [x] 4.2.6 **End-to-end ሙከራ** ለዋና ፍሰት (ዌልካም → ዋና → ማስታወሻ → Done) — `test/flows/` ተዋህዷል
- [ ] 4.2.7 **ጽሑፎችን ወደ ARB ፋይሎች** ማውጣት ለወደፊት ትርጉም (R፤ ዝቅተኛ ቅድሚያ)

### 4.3 አዲስ ባህሪያት

**"ጀምር" ለሚቸግራቸው**
- [x] 4.3.1 **Just start (2 ደቂቃ)**፦ ማንኛውም ተግባር ላይ "ለ2 ደቂቃ ብቻ" ቆጣሪ፣ ማቆም ይፈቀዳል (B፤ ቆጣሪው ከ Move)
- [x] 4.3.2 **Low-energy mode**፦ ጉልበት 1–3 በራስ-ሪፖርት፤ ዛሬ "tiny" ብቻ ይታያል። የጤና ምርመራ አይደለም (A)
- [x] 4.3.3 **Restart without shame**፦ streak ከተቋረጠ "ዛሬ ጀምር" ገጽ፣ ምንም ቅጣት የለም (A)

**ማሳወቂያ በፈጠራ**
- [x] 4.3.4 **የቃና ምርጫ**፦ ለስላሳ / ቆራጥ / አስቂኝ (R)
- [x] 4.3.5 **"ጀምር" አዝራር በማሳወቂያ**፦ First Step ይከፍታል (R)
- [x] 4.3.6 **ተለዋዋጭ ማሳሰቢያ**፦ ተግባሩ ሲጠናቀቅ ቀጣዩ ጽሑፍ ይቀየራል (R)

**ትኩረት (ADHD)**
- [x] 4.3.7 **Silent focus timer**፦ Pomodoro የለም፤ ጸጥ ያለ፣ ያለ ማቋረጥ (B)
- [x] 4.3.8 **Body doubling**፦ ቀላል የጊዜ መስመር ከ offline ambient ድምፅ ጋር (B) — የጊዜ መስመሩ ተሠርቷል፤ ድምፅ በኋላ (Claude)
- [x] 4.3.9 **Visual timer ቃል ያለው ሰዓት**፦ "ቀርቷል" በቃል — Move PR #60፣ Visual Timer (028) ተዋህዷል

**ዕለታዊ ዑደት**
- [x] 4.3.10 **Routine builder**፦ የጠዋት/የማታ ቅደም ተከተል checklist (A፤ ከ H2 ጋር)
- [x] 4.3.11 **Weekly review**፦ Wins + Habits + Move ማጠቃለያ፣ offline ግራፍ (R) — ቁጥሮች ተሠርተዋል፤ ግራፍ ገና

**ፈጣን መግቢያ**
- [x] 4.3.12 **Android Share intent**፦ ከሌላ አፕ ጽሑፍ → Brain Dump (R፤ native)
- [x] 4.3.13 **Home screen widget / Quick Settings tile**፦ ዛሬ የሚቀሩ ተግባራት (R፤ native)
- [x] 4.3.14 **Offline voice capture** (ምርምር ተጠናቋል፤ ከመልቀቅ በፊት አንሠራም — `docs/VOICE-RESEARCH.md`)፦ ⚠️ መጀመሪያ offline ድምፅ መለያ በአንድሮይድ ላይ ይፈተሽ (R፤ ምርምር ያስፈልጋል)

**Move**
- [x] 4.3.15 **Form tips (offline)**፦ push-up መመሪያ ጽሑፍ እና ምስል፣ ያለ ፍርድ (B)
- [x] 4.3.16 **Personal bests**፦ የራስ ምርጥ ቁጥር፣ ከሰዎች ጋር ንጽጽር የለም (B)
- [x] 4.3.18 **Today small win line**: Home shows "Today you finished N things" only when N > 0, no penalty at zero (PR #85)
- [x] 4.3.19 **General Just Start 2 minutes card** on Home for any task (B3) (PR #88)
- [x] 4.3.20 **Re-entry card**: "You were doing X. Next tiny step is Y." from local last-action state (B11) (PR #89)
- [x] 4.3.21 **Leave-by calculator** in Reminders: deadline minus prep minus travel (B4) (PR #90)
- [x] 4.3.22 **Personal duration memory**: actual timer durations kept on the phone only, shown as "last time this took X" (B13) (PR #91)
- [x] 4.3.23 **Did I do it?** new mini app: one-tap confirmations for door, stove, meds, keys (B8) (PR #92)
- [x] 4.3.24 **Brain Dump to Next Action** rule-based templates, no AI, via HandoffInbox (B2) (PR #93)
- [x] 4.3.25 **Bills** new mini app on the Reminders engine; a note instead of a proof photo (B16) (PR #95)
- [x] 4.3.26 **Distraction parking lot** button inside timer and focus screens (B1+B10) (PR #94)
- [x] 4.3.27 **Decision** mini app: 60-second good-enough default choices (B9, PR #97)
- [x] 4.3.28 **Focus Bubble** mini app: quiet block, offline ambient sound, parking lot (B10, PR #97)
- [x] 4.3.29 **Transition bridges** and daily facts review on Home (B11, B12, PR #97)
- [x] 4.3.30 **Rhythm** mini app: on-device personalization (B13, PR #97)
- [x] 4.3.31 **Steady** mini app: emotion and energy safety rails (B15, PR #97)
- [x] 4.3.32 **Care** mini app: gentle body cues (B17, PR #97)
- [x] 4.3.33 Friction helpers: widget quick actions and read-aloud on device (B14, PR #97)
- [x] 4.3.34 **Launch pads**: context checklists, e.g. leaving home (B7) (PR #99)

**ለማቆየት**
- [x] 4.3.17 **Gift a day**፦ ምንም ያልተሠራበት ቀን ላይ ነጻ "ዕረፍት" (A፤ ከ freeze ጋር)

### 4.4 የአፈጻጸም ቅደም ተከተል

1. **R መጀመሪያ**: 4.2.5 (core notifications) እና 4.2.1 (Settings) — ሌሎች በእነዚህ ላይ ይንጠለጠላሉ።
2. **ከዚያ በትይዩ**: A → 4.1.8–4.1.10፣ 4.2.3 (Undo ለ Habits)፣ 4.3.2፣ 4.3.3። B → 4.1.11–4.1.12፣ 4.1.14፣ 4.3.1፣ 4.3.7።
3. **R ቀሪዎቹን** በየደረጃው።
4. **የሚደመሩ ትልቅ ስራዎች** (4.3.12–4.3.14) ለየብቻ PR።

ማስታወሻ፦ እያንዳንዱ ንጥል ለየብቻ PR ነው። ከአንድ ወሰን ውጭ አይደለም።

## ምዕራፍ 4፦ ሙከራ

- [ ] ራሳችን ለ2 ሳምንት መጠቀም
- [ ] Closed test፦ ቢያንስ 12 ሞካሪዎች ለ14 ተከታታይ ቀናት (ለአዲስ የግል መለያ [ግዴታ](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en))
- [ ] ግብረመልስ መሠረት ማስተካከል

**ተጠናቀቀ፦** production access ሲፈቀድ

## ምዕራፍ 5፦ ማውጣትና ክፍያ

- [ ] ምዝገባ (መለያ) መጨመር
- [ ] ድረ-ገጽና privacy policy
- [ ] Gumroad ሽያጭና Pro መክፈቻ
- [ ] Play ገጽ፣ screenshots፣ health apps declaration

**ተጠናቀቀ፦** አፑ Play ላይ ሲወጣና የመጀመሪያው ክፍያ ሲገባ

## ምዕራፍ 6፦ ማስፋት

- [ ] በተጠቃሚዎች ጥያቄ መሠረት ቀጣይ mini appዎች
- [ ] Move (ሐሳብ)፦ የስፖርት እንቅስቃሴ ቆጣሪ (ለምሳሌ push-up)፣ ሰዓትና ብዛት መምረጥ፣ በካሜራ እንቅስቃሴን መቁጠር፤ ሁሉም በስልኩ ላይ (on-device pose detection)፣ ቪዲዮ አይቀመጥም አይላክም
