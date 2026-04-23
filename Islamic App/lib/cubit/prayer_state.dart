part of 'prayer_cubit.dart';

@immutable
class PrayerState {
  final PrayerTimes? prayerTimes;
  final HijriCalendar? todayHijri;
  final String cityName;
  final int hijriOffset;
  final String countdownText;
  final String nextPrayerName;
  final int? nextPrayerIcon;
  final int calculationMethodIndex;
  final int fontSize;

  final int fajrAdjust;
  final int sunriseAdjust;
  final int dhuhrAdjust;
  final int asrAdjust;
  final int maghribAdjust;
  final int ishaAdjust;

  const PrayerState({
    this.prayerTimes,
    this.todayHijri,
    this.cityName = "Cairo",
    this.hijriOffset = 0,
    this.countdownText = "--:--:--",
    this.nextPrayerName = "فجر الغد",
    this.nextPrayerIcon,
    this.calculationMethodIndex = 0,
    this.fontSize = 22,
    this.fajrAdjust = 0,
    this.sunriseAdjust = 0,
    this.dhuhrAdjust = 0,
    this.asrAdjust = 0,
    this.maghribAdjust = 0,
    this.ishaAdjust = 0,
  });
}

final class PrayerInitial extends PrayerState {
  const PrayerInitial() : super();
}
