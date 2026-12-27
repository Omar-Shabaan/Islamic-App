import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:sakina/widgets/font_size_slider.dart';
import 'package:sakina/widgets/app_ui.dart';
import 'dart:convert';

import 'package:sakina/constants/colors.dart';
import 'package:sakina/models/hadith40_nawawi_model.dart';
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
        title: Text("الاحاديث الاربعون النووية"),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: readJsonData(),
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
            final hadithList = snapshot.data as List;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: hadithList.length,
              itemBuilder: (context, index) {
                final Hadith40NawawiModel hadith = hadithList[index];
                return AppCard(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HadithDetailScreen(
                        items: hadithList.cast<Hadith40NawawiModel>(),
                        initial: index,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      CrescentBadge(child: Text('${index + 1}')),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          hadith.hadith.trim().split('\n').first,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ],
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

class HadithDetailScreen extends StatelessWidget {
  final List<Hadith40NawawiModel> items;
  final int initial;
  const HadithDetailScreen({
    super.key,
    required this.items,
    required this.initial,
  });

  @override
  Widget build(BuildContext context) {
    final size = context.select<PrayerCubit, int>((c) => c.state.fontSize);
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاحاديث الاربعون النووية'),
        actions: [
          IconButton(
            onPressed: () => showFontSizeSheet(context),
            icon: const Icon(Icons.format_size_rounded),
          ),
        ],
      ),
      body: PageView.builder(
        controller: PageController(initialPage: initial),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final text = items[index].hadith.trim();
          final cut = text.indexOf('\n');
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppCard(
                highlight: true,
                child: Column(
                  children: [
                    if (cut > 0)
                      Text(
                        text.substring(0, cut),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent,
                        ),
                      ),
                    const SizedBox(height: 12),
                    Text(
                      cut > 0 ? text.substring(cut).trim() : text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: size.toDouble(),
                        height: 1.9,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Text(
                  items[index].description,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: size - 4,
                    height: 1.9,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
