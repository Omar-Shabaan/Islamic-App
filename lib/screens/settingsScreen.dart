import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/widgets/font_size_slider.dart';
import 'package:adhan/adhan.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/widgets/theme_mode_selector.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:sakina/widgets/edit_hijri_card.dart';
import 'package:sakina/widgets/edit_prayer_adjustments_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Settingsscreen extends StatelessWidget {
  const Settingsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الاعدادات"), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: kEmerald,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white12,
                  child: Image.asset("assets/images/Logo.png"),
                ),
                const SizedBox(height: 12),
                const Text(
                  "لا تنسى الصلاة على رسول اللّه",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ThemeModeSelector(),
          const SizedBox(height: 10),
          const EditHijriCard(),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "تعديل  طريقه حساب مواقيت الصلاة",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                BlocSelector<PrayerCubit, PrayerState, int>(
                  selector: (state) => state.calculationMethodIndex,
                  builder: (context, selected) => Wrap(
                    spacing: 8,
                    children: [
                      for (final (i, name) in const [
                        "المساحة المصرية",
                        "أم القرى ",
                        "رابطة العالم الإسلامي",
                      ].indexed)
                        ChoiceChip(
                          label: Text(name),
                          selected: selected == i,
                          onSelected: (_) => context
                              .read<PrayerCubit>()
                              .changeCalculationMethod(i),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              children: [
                Text(
                  "تعديل حجم الخط (الاذكار والقرآن )",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const FontSizeSlider(),
              ],
            ),
          ),
          AppCard(
            child: BlocBuilder<PrayerCubit, PrayerState>(
              builder: (context, state) => Column(
                children: [
                  Text(
                    "تعديل مواقيت الصلاة",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ),
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "الفجر",
                    prayerType: Prayer.fajr,
                    value: state.fajrAdjust,
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "الشروق",
                    prayerType: Prayer.sunrise,
                    value: state.sunriseAdjust,
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "الظهر",
                    prayerType: Prayer.dhuhr,
                    value: state.dhuhrAdjust,
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "العصر",
                    prayerType: Prayer.asr,
                    value: state.asrAdjust,
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "المغرب",
                    prayerType: Prayer.maghrib,
                    value: state.maghribAdjust,
                  ),
                  EditPrayerAdjustmentsWidget(
                    prayerName: "العشاء",
                    prayerType: Prayer.isha,
                    value: state.ishaAdjust,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
