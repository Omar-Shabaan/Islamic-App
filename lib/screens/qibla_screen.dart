// ignore_for_file: sized_box_for_whitespace

import 'dart:math' as math;

import 'package:adhan/adhan.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.read<PrayerCubit>().state;
    final prayerTimes = state.prayerTimes;

    if (prayerTimes == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("اتجاه القبلة")),
        body: Center(child: CircularProgressIndicator(color: AppColors.accent)),
      );
    }

    // Calculate the Qibla direction (ettigah makka)
    final qiblaDirection = Qibla(prayerTimes.coordinates).direction;

    return Scaffold(
      appBar: AppBar(title: const Text("اتجاه القبلة")),
      body: StreamBuilder<CompassEvent>(
        stream: FlutterCompass.events,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('خطأ في قراءة البوصلة'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }
          //etigah al mobile
          double? heading = snapshot.data?.heading;

          if (heading == null) {
            return Center(
              child: Text(
                'الجهاز لا يدعم البوصلة',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            );
          }

          double angleDiff = qiblaDirection - (heading);

          return Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/kaabaBackground.jpg',
                  width: 400,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 20),
                Text(
                  "${angleDiff.abs().toStringAsFixed(0)}°",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: angleDiff.abs().toStringAsFixed(0) == '0'
                        ? AppColors.accent
                        : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 25),

                Flexible(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.rotate(
                        angle: angleDiff * (math.pi / 180),
                        child: Container(
                          width: 400,
                          height: 400,
                          child: Icon(
                            FlutterIslamicIcons.qibla,
                            color: angleDiff.abs().toStringAsFixed(0) == '0'
                                ? AppColors.accent
                                : AppColors.textSecondary,
                            size: 400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
