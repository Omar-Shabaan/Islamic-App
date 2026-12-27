import 'package:adhan/adhan.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditPrayerAdjustmentsWidget extends StatelessWidget {
  const EditPrayerAdjustmentsWidget({
    super.key,
    required this.prayerName,
    required this.prayerType,
    required this.value,
  });
  final String prayerName;
  final Prayer prayerType;
  final int value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        prayerName,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.accent,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.add),
            color: AppColors.textPrimary,
            onPressed: () {
              context.read<PrayerCubit>().changePrayerAdjustments(
                prayerType,
                value + 1,
              );
            },
          ),
          Text(
            "$value",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ),
          ),
          IconButton(
            icon: Icon(Icons.remove),
            color: AppColors.textPrimary,
            onPressed: () {
              context.read<PrayerCubit>().changePrayerAdjustments(
                prayerType,
                value - 1,
              );
            },
          ),
        ],
      ),
    );
  }
}
