# Solnest ሮድማፕ

አንድ ምዕራፍ ሳይጠናቀቅ ወደ ቀጣዩ አንሄድም።

## የሥራ ዕቅድ (ቀጣይ ደረጃዎች፣ በቅደም ተከተል)

1. **መጫን ማስተካከል፦** APK በቀጥታ የ Release ማውረጃ ሆኖ ይወጣል (zip አይደለም)፤ የስልክህን ስህተት መሠረት አድርገን እናስተካክላለን።
2. **ማረጋገጥ፦** ራሳችን 3 ቀን እንጠቀማለን፤ ማሳወቂያ በጊዜው ይድረስ፣ ባትሪ ማሻሻያ አይገድለው።
3. **ጥራት፦** `material.dart` ማዘመን፣ የአፕ አዶ፣ እውነተኛ release ፊርማ (keystore)።
4. **Move፦** ዕቅድ፣ ከዚያ ካሜራ ላይ የ push-up ቆጠራ ምሳሌ (prototype)።
5. **First Step AI፦** ከ server ጋር (API ቁልፍ በመተግበሪያው ውስጥ አይገባም)።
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

## ምዕራፍ 2፦ መሠረት (ተጠናቀቋል)

- [x] Flutter ፕሮጀክት በ ARCHITECTURE.md አወቃቀር
- [x] ቤቱ (shell)፣ Welcome፣ Library፣ mini app መጨመርና ማስወገድ
- [x] Theme (light እና dark)፣ የመረጃ ማስቀመጫ
- [x] GitHub Actions APK ግንባታ (analyze እና ሙከራዎች ያልፋሉ)
- [x] የ import አቅጣጫና የፋይል ርዝመት ራስ-ሰር ፍተሻ
- [ ] APK በስልክህ ሞክሮ ግብረመልስ
- [x] Lexend ፊደልን ማካተት
- [ ] `android/` አቃፊን በሪፖው ውስጥ ማስቀመጥ (አሁን በ CI ይፈጠራል)

**ተጠናቀቀ፦** ባዶው ቤት በስልክህ ሲሠራ

## ምዕራፍ 3፦ የመጀመሪያ mini appዎች (ተጠናቀቋል)

- [x] Brain Dump (ማስቀመጥ፣ መሰረዝ፣ ወደ First Step መላክ)
- [x] Visual Timer (5፣ 15፣ 25 ደቂቃ፣ የሚቀንስ ፀሐይ)
- [x] First Step (ያለ AI፦ ራስህ ትንንሽ እርምጃዎችን ትጨምራለህ)
- [x] Reminders (በጊዜ የተቀመጠ ማስታወሻ፣ ደረጃ በደረጃ የሚደጋገም፣ Done / Snooze 10 ደቂቃ / ነገ፣ ከ Brain Dump እና ከ First Step መላክ)
- [ ] First Step ከ AI server ጋር (ሥራውን በራስ-ሰር መከፋፈል)
- [ ] APK በስልክህ ሞክሮ ግብረመልስ

**ተጠናቀቀ፦** አራቱም በየቀኑ መጠቀም በሚያስችል ደረጃ ሲሠሩ

## ምዕራፍ 3.5፦ Habits ቤተሰብ (ተጠናቀቋል)

- [x] H1 Habits (ልምድ፣ streak፣ freeze በሳምንት 1)
- [x] H2 ጠዋት/ማታ check-in ከ Reminders ጋር
- [x] H3 Move በእጅ ቆጣሪ
- [x] H4 Move ካሜራ (ፕሮቶታይፕ፣ በስልክ ላይ ብቻ)
- [ ] H5 F-Droid ዝግጅት
- [x] Wins (ዕለታዊ ስኬት መዝገብ፣ 3 በቀን፣ የ7 ቀን እይታ)

**ተጠናቀቀ፦** H1–H3 በየቀኑ ሲሠሩ

## ምዕራፍ 3.6፦ አዲስ Mini Apps (✅ ተጠናቀቋል)

- [x] Focus Session (Pomodoro-style timer with work/break cycles)
- [x] Body Doubling (virtual accountability partner)
- [x] Today (3 Things) (pick only 3 priorities)
- [x] Bills (track recurring bills, due dates)
- [x] Reset (emotional check-in with affirmations)

**ተጠናቀቀ፦** አምስቱም በ Library ውስጥ ተጨምረው ሲታዩ

## ምዕራፍ 3.7፦ v1.2 ዕቅድ (በ BLUEPRINT ውስጥ ዝርዝሩ አለ)

እያንዳንዱ ሥራ የራሱ የተግባር ፋይል አለው (`prompts/011`–`031`)።

- [ ] Routines
- [ ] Wind Down
- [ ] Weekly Review
- [ ] Decision Helper
- [ ] Chore Sprint
- [ ] Time Anchor
- [ ] Waitlist
- [ ] Reset breathing
- [ ] Backup and restore (JSON)
- [ ] Universal "Send to..." handoffs
- [ ] Global quick capture
- [ ] Momentum (streak-free weekly view)
- [ ] Accessibility and comfort settings
- [ ] Pause mode
- [ ] Local content search
- [ ] Data versioning and migrations
- [ ] Android home-screen widgets
- [ ] Encrypted backup file (Pro)
- [ ] Template packs (First Step and Routines)
- [ ] Themes and icon packs
- [ ] Printable weekly review export

**ተጠናቀቀ፦** v1.2 ሁሉም ሲሠራና በስልክ ላይ ሲሞከር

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
