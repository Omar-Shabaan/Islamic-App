// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/screens/surah_reader_screen.dart';
import 'package:quran/quran.dart' as quran;

class SavedVersesScreen extends StatelessWidget {
  const SavedVersesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text('الآيات المحفوظة'),
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box(
          'bookmarks',
        ).listenable(keys: ['saved_verses_list']),
        builder: (context, Box box, _) {
          List savedVerses = box.get('saved_verses_list', defaultValue: []);

          if (savedVerses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bookmark_border,
                    size: 80,
                    color: AppColors.textSecondary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'لا توجد آيات محفوظة بعد',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: savedVerses.length,
            itemBuilder: (context, index) {
              var item = savedVerses[index];
              int surah = item['surah'];
              int verse = item['verse'];

              return Card(
                color: AppColors.cardBackground,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'سورة ${quran.getSurahNameArabic(surah)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.accent,
                              fontFamily: 'Uthmanic',
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: Colors.red[400],
                            ),
                            onPressed: () {
                              savedVerses.removeAt(index);
                              box.put('saved_verses_list', savedVerses);
                            },
                          ),
                        ],
                      ),
                      Divider(color: AppColors.accent.withOpacity(0.2)),
                      const SizedBox(height: 10),
                      Text(
                        quran.getVerse(surah, verse),
                        textAlign: TextAlign.justify,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'Uthmanic',
                          fontSize: 26,
                          color: AppColors.textPrimary,
                          height: 1.8,
                        ),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent.withOpacity(0.1),
                          foregroundColor: AppColors.accent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.menu_book, size: 20),
                        label: const Text(
                          'الذهاب للآيه',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SurahReaderScreen(
                                initialSurah: surah,
                                targetVerse: verse,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
