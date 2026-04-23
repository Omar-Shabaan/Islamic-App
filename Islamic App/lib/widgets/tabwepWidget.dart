import 'package:nor_al_eslam/constants/colors.dart';
import 'package:flutter/material.dart';

class Tabwepwidget extends StatelessWidget {
  final Icon icon;
  final String label;
  const Tabwepwidget({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              icon,
              SizedBox(height: 3,),
              Text(
                label,
                style: TextStyle(
                  color: AppColors.icons,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
