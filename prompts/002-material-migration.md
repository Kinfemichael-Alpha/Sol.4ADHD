# 002 — material.dart ማዘመን (Material 3 ቤተ-መጻሕፍት)

## ዓላማ
ሁሉም `package:flutter/material.dart` import ወደ አዲሱ ቤተ-መጻሕፍት ይቀየር። የ CI analyze ማስጠንቀቂያዎችን ዜሮ ማድረግ።

## ቅድመ ሁኔታ
ቅርንጫፍ `feat/material-migration` ከ `main` ላይ።

## ሥራዎች
1. `flutter analyze` የሚሰጠውን `deprecated_member_use` / deprecated import ዝርዝር ሰብስብ።
2. የ Flutter ሰነድ እንደሚመክረው ወደ አዲሱ import ቀይር። አንድም መስመር ከ120 መስመር በላይ እንዳይሆን።
3. `analysis_options.yaml` ውስጥ `--no-fatal-infos` ያስፈለገበትን ምክንያት አስወግድ፤ CI አሁን analyze ያለ `--no-fatal-infos` እንዲያልፍ `.github/workflows/android.yml` አስተካክል።
4. ባህሪ እንዳይለወጥ ሙከራዎቹ ሁሉ እንዲያልፉ አረጋግጥ።

## ያልተፈቀደ
- የንድፍ ቀለም፣ ፊደል ወይም አቀማመጥ መቀየር
- `main` ላይ push

## ማረጋገጫ
`dart run tool/check_architecture.dart`፣ `flutter analyze` (ዜሮ ስህተት፣ ዜሮ ማስጠንቀቂያ)፣ `flutter test`፣ APK ግንባታ።
