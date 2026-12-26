import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/models/hadith_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({super.key});

  Future<List<HadithModel>> readHadithData() async {
    final String response = await rootBundle.loadString(
      'assets/data/hadith.json',
    );
    return hadithModelFromJson(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          " حديث من الصحيحين 200",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<HadithModel>>(
        future: readHadithData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'خطأ في تحميل الأحاديث',
                style: TextStyle(color: AppColors.textPrimary),
              ),
            );
          }
          if (snapshot.hasData) {
            final hadithList = snapshot.data!;

            return ListView.builder(
              itemCount: hadithList.length,
              itemBuilder: (context, index) {
                final hadith = hadithList[index]; 

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Card(
                    color: AppColors.cardBackground,
                    elevation: 5.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                      side: BorderSide(color: AppColors.accent, width: 1.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            hadith.narrator,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.accent,
                            ),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                          const Divider(color: Colors.grey, height: 20),
                          Text(
                            hadith.text,
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textPrimary,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.justify,
                            textDirection: TextDirection.rtl,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "رواه: ${hadith.source}",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                              textDirection: TextDirection.rtl,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('لا توجد بيانات'));
        },
      ),
    );
  }
}
