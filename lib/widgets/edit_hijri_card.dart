import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditHijriCard extends StatelessWidget {
  const EditHijriCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.calendar_month, color: AppColors.accent, size: 28),
        title: Text(
          "تعديل التاريخ الهجري",
          style: TextStyle(color: AppColors.textPrimary, fontSize: 20),
        ),
        subtitle: BlocBuilder<PrayerCubit, PrayerState>(
          builder: (context, state) {
            return Text(
              "الفارق الحالي: ${state.hijriOffset} يوم",
              style: TextStyle(color: AppColors.textSecondary),
            );
          },
        ),
        onTap: () {
          _showEditBottomSheet(context);
        },
      ),
    );
  }

  void _showEditBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return BlocProvider.value(
          value: context.read<PrayerCubit>(),
          child: Container(
            padding: const EdgeInsets.all(20),
            height: 250,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "تعديل التاريخ الهجري",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () =>
                          context.read<PrayerCubit>().decreaseHijriOffset(),
                      icon: Icon(
                        Icons.remove_circle_outline,
                        size: 40,
                        color: AppColors.icons,
                      ),
                    ),
                    const SizedBox(width: 20),
                    BlocBuilder<PrayerCubit, PrayerState>(
                      builder: (context, state) {
                        return Text(
                          "${state.hijriOffset}",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      onPressed: () =>
                          context.read<PrayerCubit>().increaseHijriOffset(),
                      icon: Icon(
                        Icons.add_circle_outline,
                        size: 40,
                        color: AppColors.icons,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  "هذا التعديل يغير تاريخ اليوم في الشاشة الرئيسية",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
