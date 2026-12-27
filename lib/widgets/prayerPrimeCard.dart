// ignore_for_file: deprecated_member_use, unnecessary_string_interpolations

import 'dart:async';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Prayerprimecard extends StatefulWidget {
  const Prayerprimecard({super.key});

  @override
  State<Prayerprimecard> createState() => _PrayerprimecardState();
}

class _PrayerprimecardState extends State<Prayerprimecard> {
  final ValueNotifier<int> _secondsNotifier = ValueNotifier<int>(0);
  final ValueNotifier<bool> _isAzanNowNotifier = ValueNotifier<bool>(false);

  String _currentAzanName = "";
  int _currentAzanIcon = 0;
  Timer? _logicTimer;

  @override
  void initState() {
    super.initState();
    _logicTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _runPerformanceLogic();
    });
  }

  @override
  void dispose() {
    _logicTimer?.cancel();
    _secondsNotifier.dispose();
    _isAzanNowNotifier.dispose();
    super.dispose();
  }

  void _runPerformanceLogic() {
    final state = context.read<PrayerCubit>().state;
    final pt = state.prayerTimes;
    if (pt == null) return;

    final now = DateTime.now();
    bool found = false;

    final Map<String, DateTime> times = {
      "الفجر": pt.fajr,
      "الظهر": pt.dhuhr,
      "العصر": pt.asr,
      "المغرب": pt.maghrib,
      "العشاء": pt.isha,
    };

    for (var entry in times.entries) {
      final prayerTime = entry.value;
      final endWindow = prayerTime.add(const Duration(minutes: 2));

      if (now.isAfter(prayerTime) && now.isBefore(endWindow)) {
        found = true;
        _secondsNotifier.value = endWindow.difference(now).inSeconds;

        if (_isAzanNowNotifier.value == false ||
            _currentAzanName != entry.key) {
          _currentAzanName = entry.key;
          _currentAzanIcon = _getIconIndexForPrayer(entry.key);
          _isAzanNowNotifier.value = true;
          setState(() {});
        }
        break;
      }
    }

    if (!found && _isAzanNowNotifier.value == true) {
      _isAzanNowNotifier.value = false;
      setState(() {});
    }
  }

  int _getIconIndexForPrayer(String name) {
    if (name.contains("فجر")) return 0;
    if (name.contains("ظهر")) return 2;
    if (name.contains("عصر")) return 3;
    if (name.contains("مغرب")) return 4;
    if (name.contains("عشاء")) return 5;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrayerCubit>();
    int arabWeekday = ((DateTime.now().weekday + 1) % 7 + 1);

    return ValueListenableBuilder<bool>(
      valueListenable: _isAzanNowNotifier,
      builder: (context, isAzanNow, _) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage("assets/images/backgroundCard.png"),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                const Color(0xFF0F3A30).withValues(alpha: 0.86),
                BlendMode.srcATop,
              ),
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Color(0x441F6152),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocSelector<PrayerCubit, PrayerState, String>(
                    selector: (state) => state.cityName,
                    builder: (context, cityName) {
                      return Text(
                        cityName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      );
                    },
                  ),
                  const Icon(
                    Icons.location_on_outlined,
                    color: const Color(0xFFE6B84C),
                    size: 30,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              BlocBuilder<PrayerCubit, PrayerState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      Icon(
                        cubit.prayerIcons[isAzanNow
                            ? _currentAzanIcon
                            : (state.nextPrayerIcon ?? 0)],
                        color: const Color(0xFFE6B84C),
                        size: 45,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        isAzanNow ? _currentAzanName : state.nextPrayerName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        isAzanNow
                            ? "حان الآن موعد الصلاة"
                            : "الصلاه القادمه بعد",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: isAzanNow
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 5),
                      isAzanNow
                          ? ValueListenableBuilder<int>(
                              valueListenable: _secondsNotifier,
                              builder: (context, seconds, _) {
                                int m = seconds ~/ 60;
                                int s = seconds % 60;
                                String timeStr =
                                    '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
                                return Text(
                                  timeStr,
                                  style: const TextStyle(
                                    color: const Color(0xFFE6B84C),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                );
                              },
                            )
                          : BlocSelector<PrayerCubit, PrayerState, String>(
                              selector: (state) => state.countdownText,
                              builder: (context, countdown) {
                                return Text(
                                  countdown,
                                  style: const TextStyle(
                                    color: const Color(0xFFE6B84C),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                );
                              },
                            ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${cubit.daysNames[arabWeekday - 1]}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                        ),
                      ),
                      BlocSelector<PrayerCubit, PrayerState, String>(
                        selector: (state) =>
                            state.todayHijri?.toFormat("dd MMMM yyyy") ?? "",
                        builder: (context, hijriDate) {
                          return Text(
                            hijriDate,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 17,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
