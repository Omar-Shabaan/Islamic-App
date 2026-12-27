import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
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
      appBar: AppBar(title: Text(categoryName)),
      body: ListView.builder(
        itemCount: azkarList.length,
        itemBuilder: (context, index) {
          final zikr = azkarList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "${zikr.text}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.read<PrayerCubit>().fontSize.toDouble(),
                      height: 1.8,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Chip(
                      shape: const StadiumBorder(),
                      side: BorderSide.none,
                      backgroundColor: AppColors.accent.withValues(alpha: 0.14),
                      label: Text(
                        "${zikr.count} مرة",
                        style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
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
