// ignore_for_file: unnecessary_string_interpolations

import 'dart:convert';

import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/cubit/prayer_cubit.dart';
import 'package:nor_al_eslam/models/asmaaAllahModel.dart';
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
      appBar: AppBar(
        title: const Text(
          "اسماء الله",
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
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.hasData) {
            final asmaaAllahList = snapshot.data as List;

            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                childAspectRatio: 2.0,
              ),
              itemCount: asmaaAllahList.length,
              itemBuilder: (context, index) {
                final AsmaaAllahModel model = asmaaAllahList[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: AppColors.cardBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      side: BorderSide(color: AppColors.accent, width: 1.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: AppColors.cardBackground,
                              child: Text(
                                "${model.id}",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accent,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          Text(
                            "${model.name}",
                            style: TextStyle(
                              fontSize: context.read<PrayerCubit>().fontSize.toDouble() + 4.0,
                              fontWeight: FontWeight.bold,
                              color: AppColors.accent,
                            ),
                          ),
                          const Divider(color: Colors.grey, height: 10),
                          Text(
                            "${model.text}",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.textSecondary,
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
          return const Center(child: Text('No Data'));
        },
      ),
    );
  }
}
