// ignore_for_file: deprecated_member_use, sized_box_for_whitespace

import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/cubit/sebha_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "سبحة الأذكار",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Center(
        child: BlocBuilder<SebhaCubit, SebhaState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "المجموع: ${state.totalCounter}",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    state.zikr[state.currentZikr],
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 300,
                    height: 300,
                    child: GestureDetector(
                      onTap: () {
                        context.read<SebhaCubit>().incrementCounter();
                      },
                      child: LiquidCircularProgressIndicator(
                        value: state.counter / 33.0,
                        backgroundColor: AppColors.background,
                        valueColor: AlwaysStoppedAnimation(AppColors.accent),
                        borderColor: AppColors.accent,
                        borderWidth: 5.0,
                        direction: Axis.vertical,
                        center: Text(
                          "${state.counter}/33",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
