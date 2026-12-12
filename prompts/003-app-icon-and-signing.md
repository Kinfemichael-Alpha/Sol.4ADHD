# 003 — የአፕ አዶና የ release ፊርማ

## ዓላማ
አፑ ጥሩ አዶ እንዲኖረው፣ እና release APK በቋሚ ፊርማ እንዲፈረም (ዴቡግ ቁልፍ ሳይሆን)።

## ቅድመ ሁኔታ
ቅርንጫፍ `feat/icon-signing` ከ `main` ላይ።

## ሥራዎች
1. `assets/icon/icon.png` (1024×1024) ይፍጠሩ፤ ዳራ ጥቁር ሰማያዊ `#1B2440`፣ ምልክቱ ፀሐይ (`#FFC247`) በ nest ቅርጽ። የንድፍ ቀለሞቹን `lib/core/theme/colors.dart` ይከተሉ።
2. `flutter_launcher_icons` ጨምረው `pubspec.yaml` ውስጥ Android ብቻ አዋቅረው፣ `dart run flutter_launcher_icons` ያሂዱ። ውጤቱን commit ያድርጉ።
3. Release ፊርማ፦ `android/app/build.gradle.kts` ውስጥ `signingConfigs.release` ከ `key.properties` ፋይል ያንብብ። `key.properties` እና `*.jks` በ `.gitignore` መካተቱን አረጋግጥ። **keystore ፋይል አይፍጠሩ እና አይጨምሩ።** ፋይሉ ከሌለ ግንባታው ዴቡግ ፊርማ እንዲጠቀም fallback ያድርጉ።
4. የ CI workflow ውስጥ `key.properties` እና keystore ከ GitHub Secrets (`ANDROID_KEYSTORE_BASE64`፣ `ANDROID_KEY_PASSWORD`፣ `ANDROID_KEY_ALIAS`፣ `ANDROID_STORE_PASSWORD`) ይወጡ፤ ሚስጥሮቹ ከሌሉ ዴቡግ ፊርማ።

## ያልተፈቀደ
- ምስጢሮችን (passwords፣ keystore) በኮድ ወይም ሰነድ ውስጥ መጻፍ
- `main` ላይ push

## ማረጋገጫ
CI ያልፋል፤ APK ይገነባል፤ `.gitignore` ምስጢሮቹን ይከላከላል።
