import 'package:adhan/adhan.dart';
import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/cubit/prayer_cubit.dart';
import 'package:nor_al_eslam/widgets/edit_hijri_card.dart';
import 'package:nor_al_eslam/widgets/edit_prayer_adjustments_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

class Settingsscreen extends StatelessWidget {
  const Settingsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "الاعدادات",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 45,
                    child: Image.asset("assets/images/Logo.png"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "لا تنسى الصلاة على رسول اللّه",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // edit hijri
              EditHijriCard(),
              
              SizedBox(height: 10),
              // t3del 7sab mawaqet al salah
              Card(
                child: ListTile(
                  leading: Icon(
                    FlutterIslamicIcons.locationMosque,
                    color: AppColors.accent,
                    size: 28,
                  ),
                  title: const Text(
                    "تعديل  طريقه حساب مواقيت الصلاة",
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 20),
                  ),
                  trailing: BlocSelector<PrayerCubit, PrayerState, int>(
                    selector: (state) => state.calculationMethodIndex,
                    builder: (context, calculationMethodIndex) {
                      return DropdownButton<int>(
                        icon: Icon(Icons.arrow_drop_down, color: AppColors.icons),
                        dropdownColor: AppColors.cardBackground,
                        style: TextStyle(color: AppColors.textPrimary),
                        value: calculationMethodIndex,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                            value: 0,
                            child: Text("المساحة المصرية"),
                          ),
                          DropdownMenuItem(value: 1, child: Text("أم القرى ")),
                          DropdownMenuItem(
                            value: 2,
                            child: Text("رابطة العالم الإسلامي"),
                          ),
                        ],
                        onChanged: (value) {
                          context.read<PrayerCubit>().changeCalculationMethod(
                            value!,
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
        
              SizedBox(height: 10),
              // edit font size
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.format_size_outlined,
                    color: AppColors.accent,
                    size: 28,
                  ),
                  title: const Text(
                    "تعديل حجم الخط (الاذكار والقرآن )",
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 20),
                  ),
                  trailing: BlocSelector<PrayerCubit, PrayerState, int>(
                    selector: (state) => state.fontSize,
                    builder: (context, fontSize) {
                      return DropdownButton<int>(
                        icon: Icon(Icons.arrow_drop_down, color: AppColors.icons),
                        dropdownColor: AppColors.cardBackground,
                        style: TextStyle(color: AppColors.textPrimary),
                        value: fontSize,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(value: 22, child: Text("22")),
                          DropdownMenuItem(value: 24, child: Text("24")),
                          DropdownMenuItem(value: 26, child: Text("26")),
                          DropdownMenuItem(value: 28, child: Text("28")),
                          DropdownMenuItem(value: 30, child: Text("30")),
                          DropdownMenuItem(value: 32, child: Text("32")),
                          DropdownMenuItem(value: 34, child: Text("34")),
                          DropdownMenuItem(value: 36, child: Text("36")),
                        ],
                        onChanged: (value) {
                          context.read<PrayerCubit>().editFontSize(value!);
                        },
                      );
                    },
                  ),
                ),
              ),
        
              SizedBox(height: 10),
              // edit prayer adjustments
              Card(
                child: BlocBuilder<PrayerCubit, PrayerState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "تعديل مواقيت الصلاة",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                        EditPrayerAdjustmentsWidget(
                          prayerName: "الفجر",
                          prayerType: Prayer.fajr,
                          value: state.fajrAdjust,
                        ),
        
                        const Divider(height: 1, thickness: 1),
        
                        EditPrayerAdjustmentsWidget(
                          prayerName: "الشروق",
                          prayerType: Prayer.sunrise,
                          value: state.sunriseAdjust,
                        ),
        
                        const Divider(height: 1, thickness: 1),
        
                        EditPrayerAdjustmentsWidget(
                          prayerName: "الظهر",
                          prayerType: Prayer.dhuhr,
                          value: state.dhuhrAdjust,
                        ),
        
                        const Divider(height: 1, thickness: 1),
        
                        EditPrayerAdjustmentsWidget(
                          prayerName: "العصر",
                          prayerType: Prayer.asr,
                          value: state.asrAdjust,
                        ),
        
                        const Divider(height: 1, thickness: 1),
        
                        EditPrayerAdjustmentsWidget(
                          prayerName: "المغرب",
                          prayerType: Prayer.maghrib,
                          value: state.maghribAdjust,
                        ),
        
                        const Divider(height: 1, thickness: 1),
        
                        EditPrayerAdjustmentsWidget(
                          prayerName: "العشاء",
                          prayerType: Prayer.isha,
                          value: state.ishaAdjust,
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
