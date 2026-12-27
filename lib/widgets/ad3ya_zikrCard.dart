import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/models/ad3ya_azkar_model.dart';
import 'package:sakina/screens/ad3ya_azkar_screen.dart';
import 'package:flutter/material.dart';

class Ad3yaZikrcard extends StatefulWidget {
  final Ad3yaAzkarModel ad3yaAzkarModel;
  const Ad3yaZikrcard({super.key, required this.ad3yaAzkarModel});

  @override
  State<Ad3yaZikrcard> createState() => _Ad3yaZikrcardState();
}

class _Ad3yaZikrcardState extends State<Ad3yaZikrcard> {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Ad3yaAzkarScreen(
              categoryName: widget.ad3yaAzkarModel.category,
              azkarList: widget.ad3yaAzkarModel.array,
            ),
          ),
        );
      },
      child: Row(
        children: [
          CrescentBadge(
            child: Icon(
              Icons.mosque_rounded,
              size: 16,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              widget.ad3yaAzkarModel.category,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
