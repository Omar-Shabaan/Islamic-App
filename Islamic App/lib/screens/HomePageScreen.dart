// ignore_for_file: sort_child_properties_last

import 'package:adhan/adhan.dart';
import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/cubit/prayer_cubit.dart';
import 'package:nor_al_eslam/utils/tabItems.dart';
import 'package:nor_al_eslam/widgets/prayerPrimeCard.dart';
import 'package:nor_al_eslam/widgets/prayerTimeCard.dart';
import 'package:nor_al_eslam/widgets/tabwepWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class Homepagescreen extends StatelessWidget {
  const Homepagescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("مواقيت الصلاة")),
      body: BlocSelector<PrayerCubit, PrayerState, PrayerTimes?>(
        selector: (state) => state.prayerTimes,
        builder: (context, prayerTimes) {
          if (prayerTimes == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }
          final cubit = context.read<PrayerCubit>();

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Prayerprimecard(),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemCount: TabItems.getTabItems().length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                  TabItems.getTabItems()[index]["page"],
                              ),
                            );
                          },
                          child: Tabwepwidget(
                            icon: Icon(
                              TabItems.getTabItems()[index]["icon"],
                              color: AppColors.icons,
                              size: 50,
                            ),
                            label: TabItems.getTabItems()[index]["label"],
                          ),
                        );
                      },
                    ),
                  ),
                  Prayertimecard(
                    prayerName: "الفجر",
                    prayerTime: DateFormat.jm().format(prayerTimes.fajr),
                    icon: cubit.prayerIcons[0],
                  ),
                  Prayertimecard(
                    prayerName: "الشروق",
                    prayerTime: DateFormat.jm().format(prayerTimes.sunrise),
                    icon: cubit.prayerIcons[1],
                  ),
                  Prayertimecard(
                    prayerName: "الظهر",
                    prayerTime: DateFormat.jm().format(prayerTimes.dhuhr),
                    icon: cubit.prayerIcons[2],
                  ),
                  Prayertimecard(
                    prayerName: "العصر",
                    prayerTime: DateFormat.jm().format(prayerTimes.asr),
                    icon: cubit.prayerIcons[3],
                  ),
                  Prayertimecard(
                    prayerName: "المغرب",
                    prayerTime: DateFormat.jm().format(prayerTimes.maghrib),
                    icon: cubit.prayerIcons[4],
                  ),
                  Prayertimecard(
                    prayerName: "العشاء",
                    prayerTime: DateFormat.jm().format(prayerTimes.isha),
                    icon: cubit.prayerIcons[5],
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
