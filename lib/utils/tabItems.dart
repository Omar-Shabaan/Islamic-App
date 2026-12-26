import 'package:flutter/material.dart';
import 'package:nor_al_eslam/screens/asmaa_allah_screen.dart';
import 'package:nor_al_eslam/screens/categoriesScreen.dart';
import 'package:nor_al_eslam/screens/hadith40_screen.dart';
import 'package:nor_al_eslam/screens/hadith_screen.dart';
import 'package:nor_al_eslam/screens/hajj_screen.dart';
import 'package:nor_al_eslam/screens/qibla_screen.dart';
import 'package:nor_al_eslam/screens/quran_index_screen.dart';
import 'package:nor_al_eslam/screens/sebha_screen.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:nor_al_eslam/screens/taqweem_screen.dart';
import 'package:nor_al_eslam/screens/umrah_screen.dart';

class TabItems {
  static List<Map<String, dynamic>> getTabItems() {
    return [
      {
        "label": "الأذكار",
        "icon": FlutterIslamicIcons.prayer,
        "page": const Categoriesscreen(),
      },
      {
        "label": "القرآن",
        "icon": FlutterIslamicIcons.quran,
        "page": const QuranIndexScreen(),
      },
      {
        "label": "القبلة",
        "icon": FlutterIslamicIcons.qibla,
        "page": const QiblaScreen(),
      },
      {
        "label": "السبحة",
        "icon": FlutterIslamicIcons.solidTasbih,
        "page": const SebhaScreen(),
      },
      {
        "label": "اسماء الله",
        "icon": FlutterIslamicIcons.allah99,
        "page": const AsmaaAllahScreen(),
      },
      {
        "label": "التقويم",
        "icon": FlutterIslamicIcons.calendar,
        "page": const TaqweemScreen(),
      },
      {
        "label": "احاديث",
        "icon": Icons.nightlight_outlined,
        "page": const HadithScreen(),
      },
      {
        "label": "الاربعون النووية",
        "icon": Icons.nightlight_round,
        "page": const Hadith40Screen(),
      },
      {
        "label" : "مناسك الحج",
        "icon" : FlutterIslamicIcons.solidKaaba,
        "page" : const HajjScreen(),
      },
      {
        "label" : "مناسك العمرة",
        "icon" : FlutterIslamicIcons.kaaba,
        "page" : const UmrahScreen(),
      }
    ];
  }
}
