import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/models/ad3ya_azkar_model.dart';
import 'package:nor_al_eslam/screens/ad3ya_azkar_screen.dart';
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
    return InkWell(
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
      child: Text(
        widget.ad3yaAzkarModel.category,
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
