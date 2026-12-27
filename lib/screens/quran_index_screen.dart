import 'package:sakina/widgets/app_ui.dart';
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/screens/saved_verses_screen.dart';
import 'package:sakina/screens/surah_reader_screen.dart';
import 'package:quran/quran.dart' as quran;

class QuranIndexScreen extends StatefulWidget {
  const QuranIndexScreen({Key? key}) : super(key: key);

  @override
  State<QuranIndexScreen> createState() => _QuranIndexScreenState();
}

class _QuranIndexScreenState extends State<QuranIndexScreen> {
  final List<dynamic> _indexItems = [];

  @override
  void initState() {
    super.initState();
    _buildFlatIndex();
  }

  void _buildFlatIndex() {
    _indexItems.clear();
    int lastJuz = 0;
    for (int i = 1; i <= 114; i++) {
      int currentJuz = quran.getJuzNumber(i, 1);
      if (currentJuz == lastJuz + 2) {
        _indexItems.add("جزء ${currentJuz - 1}");
      }
      if (currentJuz != lastJuz) {
        _indexItems.add("جزء $currentJuz");
        lastJuz = currentJuz;
      }
      _indexItems.add(i);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('القرآن الكريم'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SavedVersesScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: ListView.builder(
        itemCount: _indexItems.length,
        itemBuilder: (context, index) {
          final item = _indexItems[index];

          if (item is String) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Divider(color: AppColors.border, thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      item,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: AppColors.border, thickness: 1),
                  ),
                ],
              ),
            );
          }

          int surahNumber = item as int;
          bool isMakkah = quran.getPlaceOfRevelation(surahNumber) == 'Makkah';

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AppCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SurahReaderScreen(initialSurah: surahNumber),
                  ),
                );
              },
              child: Row(
                children: [
                  CrescentBadge(child: Text("$surahNumber")),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          quran.getSurahNameArabic(surahNumber),
                          style: TextStyle(
                            fontFamily: 'Uthmanic',
                            fontSize: 23,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${isMakkah ? 'مكية' : 'مدنية'} • آياتها ${quran.getVerseCount(surahNumber)}',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    quran.getSurahName(surahNumber),
                    style: TextStyle(color: AppColors.accent, fontSize: 13),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
