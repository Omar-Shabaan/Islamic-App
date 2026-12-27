import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';

class TaqweemScreen extends StatefulWidget {
  const TaqweemScreen({super.key});

  @override
  State<TaqweemScreen> createState() => _TaqweemScreenState();
}

class _TaqweemScreenState extends State<TaqweemScreen> {
  int? currentViewYear;
  int? currentViewMonth;
  HijriCalendar? displayedMonth;

  void _refreshCalendar() {
    DateTime gregorianFirstDay = HijriCalendar().hijriToGregorian(
      currentViewYear!,
      currentViewMonth!,
      1,
    );
    displayedMonth = HijriCalendar.fromDate(gregorianFirstDay);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrayerCubit, PrayerState>(
      builder: (context, state) {
        final HijriCalendar? todayWithOffset = state.todayHijri;

        currentViewYear ??= todayWithOffset!.hYear;
        currentViewMonth ??= todayWithOffset!.hMonth;
        if (displayedMonth == null) _refreshCalendar();

        int emptyCells = _calculateEmptyCells();
        int daysInMonth = displayedMonth!.lengthOfMonth;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              "التقويم الهجري",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ),
          body: Column(
            children: [
              const SizedBox(height: 25),
              Row(
                children: [
                  IconButton(
                    onPressed: () => _changeMonth(-1),
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: AppColors.accent,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "${displayedMonth!.toFormat("MMMM")} $currentViewYear",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => _changeMonth(1),
                    icon: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              const _DaysHeader(),

              const SizedBox(height: 10),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1,
                ),
                itemCount: emptyCells + daysInMonth,
                itemBuilder: (context, index) {
                  if (index < emptyCells) return const SizedBox();

                  int dayNumber = index - emptyCells + 1;

                  bool isToday =
                      (dayNumber == todayWithOffset!.hDay &&
                      currentViewMonth == todayWithOffset.hMonth &&
                      currentViewYear == todayWithOffset.hYear);

                  return Container(
                    margin: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.accent
                          : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                        color: AppColors.accent.withOpacity(0.5),
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "$dayNumber",
                        style: TextStyle(
                          color: isToday ? Colors.white : AppColors.textPrimary,
                          fontWeight: isToday
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _changeMonth(int increment) {
    setState(() {
      currentViewMonth = currentViewMonth! + increment;
      if (currentViewMonth! > 12) {
        currentViewYear = currentViewYear! + 1;
        currentViewMonth = 1;
      } else if (currentViewMonth! < 1) {
        currentViewYear = currentViewYear! - 1;
        currentViewMonth = 12;
      }
      _refreshCalendar();
    });
  }

  int _calculateEmptyCells() {
    DateTime firstDay = HijriCalendar().hijriToGregorian(
      currentViewYear!,
      currentViewMonth!,
      1,
    );
    return (firstDay.weekday + 1) % 7;
  }
}

class _DaysHeader extends StatelessWidget {
  const _DaysHeader();
  @override
  Widget build(BuildContext context) {
    final days = [
      "السبت",
      "الأحد",
      "الإثنين",
      "الثلاثاء",
      "الأربعاء",
      "الخميس",
      "الجمعة",
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: days
            .map(
              (d) => Expanded(
                child: Center(
                  child: Text(
                    d,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
