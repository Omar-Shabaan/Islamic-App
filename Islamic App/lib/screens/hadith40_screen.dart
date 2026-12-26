import 'dart:convert';

import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/models/hadith40_nawawi_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Hadith40Screen extends StatelessWidget {
  const Hadith40Screen({super.key});

  Future<List<dynamic>> readJsonData() async {
    final String reponse = await rootBundle.loadString(
      'assets/data/40-hadith-nawawi.json',
    );
    final data = await json.decode(reponse) as List;
    return data.map((e) => Hadith40NawawiModel.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "الاحاديث الاربعون النووية",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: readJsonData(),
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
            final hadithList = snapshot.data as List;

            return ListView.builder(
              itemCount: hadithList.length,
              itemBuilder: (context, index) {
                final Hadith40NawawiModel hadith = hadithList[index]; 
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
                            hadith.hadith,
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
                            hadith.description,
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textPrimary,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.justify,
                            textDirection: TextDirection.rtl,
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