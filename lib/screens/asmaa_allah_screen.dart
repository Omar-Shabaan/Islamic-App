import 'package:sakina/widgets/app_ui.dart';
// ignore_for_file: unnecessary_string_interpolations

import 'dart:convert';

import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:sakina/models/asmaaAllahModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AsmaaAllahScreen extends StatelessWidget {
  const AsmaaAllahScreen({super.key});

  Future<List<dynamic>> readJsonData() async {
    final String reponse = await rootBundle.loadString(
      'assets/data/asmaa_allah.json',
    );
    final data = await json.decode(reponse) as List;
    return data.map((e) => AsmaaAllahModel.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("اسماء الله"), centerTitle: true),
      body: FutureBuilder(
        future: readJsonData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.hasData) {
            final asmaaAllahList = snapshot.data as List;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: asmaaAllahList.length,
              itemBuilder: (context, index) {
                final AsmaaAllahModel model = asmaaAllahList[index];
                return AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CrescentBadge(child: Text("${model.id}")),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${model.name}",
                              style: TextStyle(
                                fontSize:
                                    context
                                        .read<PrayerCubit>()
                                        .fontSize
                                        .toDouble() +
                                    4,
                                fontWeight: FontWeight.bold,
                                color: AppColors.accent,
                              ),
                            ),
                            Text(
                              "${model.text}",
                              style: TextStyle(
                                fontSize: 15,
                                height: 1.7,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No Data'));
        },
      ),
    );
  }
}
