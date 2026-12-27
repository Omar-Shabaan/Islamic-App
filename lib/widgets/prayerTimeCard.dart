import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/constants/colors.dart';
import 'package:flutter/material.dart';

class Prayertimecard extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  final IconData icon;

  const Prayertimecard({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PrayerCubit, PrayerState, bool>(
      selector: (state) => state.nextPrayerName.contains(prayerName),
      builder: (context, isNext) => AppCard(
        highlight: isNext,
        child: Row(
          children: [
            CrescentBadge(child: Icon(icon, size: 19, color: AppColors.accent)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                prayerName,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              prayerTime,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isNext ? AppColors.accent : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
