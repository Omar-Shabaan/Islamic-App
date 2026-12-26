// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/screens/saved_verses_screen.dart';
import 'package:nor_al_eslam/screens/surah_reader_screen.dart';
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
        title: const Text(
          'القرآن الكريم',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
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
                  const Expanded(
                    child: Divider(color: Colors.white10, thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Divider(color: Colors.white10, thickness: 1),
                  ),
                ],
              ),
            );
          }

          int surahNumber = item as int;
          bool isMakkah = quran.getPlaceOfRevelation(surahNumber) == 'Makkah';

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 5,
            ),
            leading: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accent, width: 1.5),
              ),
              child: Center(
                child: Text(
                  "$surahNumber",
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            title: Text(
              quran.getSurahNameArabic(surahNumber),
              style: const TextStyle(
                fontFamily: 'Uthmanic',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(
                  isMakkah
                      ? FlutterIslamicIcons.kaaba
                      : FlutterIslamicIcons.mosque,
                  size: 14,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 5),
                Text(
                  '${isMakkah ? 'مكية' : 'مدنية'} • آياتها ${quran.getVerseCount(surahNumber)}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
            trailing: Text(
              quran.getSurahName(surahNumber),
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SurahReaderScreen(initialSurah: surahNumber),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
