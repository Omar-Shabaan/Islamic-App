import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/cubit/prayer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Ad3yaAzkarScreen extends StatelessWidget {
  final String categoryName;
  final List<dynamic> azkarList;
  const Ad3yaAzkarScreen({
    super.key,
    required this.categoryName,
    required this.azkarList,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          categoryName,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: azkarList.length,
        itemBuilder: (context, index) {
          final zikr = azkarList[index];
          return Card(
            color: AppColors.cardBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              side: BorderSide(color: AppColors.accent, width: 1.0),
            ),
            margin: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocSelector<PrayerCubit, PrayerState, int>(
                selector: (state) {
                  return 22;
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "${zikr.text}",
                        style: TextStyle(
                          fontSize: context.read<PrayerCubit>().fontSize.toDouble(),
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${zikr.count} مرة",
                        style: TextStyle(
                          fontSize: context.read<PrayerCubit>().fontSize.toDouble() - 6.0,
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
