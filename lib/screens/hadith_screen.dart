import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/models/hadith_model.dart';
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
      appBar: AppBar(title: Text(" 200 حديث من الصحيحين"), centerTitle: true),
      body: FutureBuilder<List<HadithModel>>(
        future: readHadithData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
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
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: HadithCard(
                    title: hadith.narrator,
                    body: hadith.text,
                    footer: "رواه: ${hadith.source}",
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
