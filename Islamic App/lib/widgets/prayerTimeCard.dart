import 'package:nor_al_eslam/constants/colors.dart';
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
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: AppColors.cardBackground),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon , color: AppColors.icons,size: 28,),
                const SizedBox(width: 15,),
                Text(
                  prayerName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                
              ],
            ),
            Text(
              prayerTime,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}