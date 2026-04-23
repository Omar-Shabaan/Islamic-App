// ignore_for_file: avoid_print
import 'dart:async';

import 'package:adhan/adhan.dart';
import 'package:nor_al_eslam/services/notification_helper.dart';
import 'package:nor_al_eslam/services/user_location.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive/hive.dart';
import 'package:permission_handler/permission_handler.dart';

part 'prayer_state.dart';

class PrayerCubit extends Cubit<PrayerState> {
  String nextPrayerName = "";
  int nextPrayerIcon = 0;
  String countdownText = "00:00:00";
  int hijriOffset = 0;
  String cityName = "Cairo";
  int calculationMethodIndex = 0;
  int fontSize = 22;
  int fajrAdjust = 0;
  int sunriseAdjust = 0;
  int dhuhrAdjust = 0;
  int asrAdjust = 0;
  int maghribAdjust = 0;
  int ishaAdjust = 0;

  var box = Hive.box('settingBox');

  DateTime meladiDate = DateTime.now();
  PrayerTimes? prayerTimes;
  Prayer? nextPrayer;

  Duration timeRemaining = Duration.zero;
  Timer? timer;
  HijriCalendar todayHijri = HijriCalendar.now();

  final List<String> daysNames = [
    'السبت',
    'الاحد',
    'الاثنين',
    'الثلاثاء',
    'الاربع',
    'الخميس',
    'الجمعه',
  ];

  final List<IconData> prayerIcons = [
    Icons.nights_stay_outlined,
    Icons.wb_twilight,
    Icons.wb_sunny_outlined,
    Icons.sunny,
    Icons.nights_stay,
    Icons.nightlight_round,
  ];

  String getPrayerNameInArabic(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return "الفجر";
      case Prayer.sunrise:
        return "الشروق";
      case Prayer.dhuhr:
        return "الظهر";
      case Prayer.asr:
        return "العصر";
      case Prayer.maghrib:
        return "المغرب";
      case Prayer.isha:
        return "العشاء";
      default:
        return "غير محدد";
    }
  }

  int getIconNextPrayer(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 0;
      case Prayer.sunrise:
        return 1;
      case Prayer.dhuhr:
        return 2;
      case Prayer.asr:
        return 3;
      case Prayer.maghrib:
        return 4;
      case Prayer.isha:
        return 5;
      default:
        return 0;
    }
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  PrayerCubit() : super(PrayerInitial());

  Future<void> setupPrayerTimes() async {
    hijriOffset = box.get('hijriOffset', defaultValue: 0);
    double? savedLat = box.get('lat');
    double? savedLong = box.get('lng');
    cityName = box.get('cityName', defaultValue: "Cairo");
    calculationMethodIndex = box.get('calculationMethodIndex', defaultValue: 0);
    fontSize = box.get('fontSize', defaultValue: 22);

    fajrAdjust = box.get('fajrAdjust', defaultValue: 0);
    sunriseAdjust = box.get('sunriseAdjust', defaultValue: 0);
    dhuhrAdjust = box.get('dhuhrAdjust', defaultValue: 0);
    asrAdjust = box.get('asrAdjust', defaultValue: 0);
    maghribAdjust = box.get('maghribAdjust', defaultValue: 0);
    ishaAdjust = box.get('ishaAdjust', defaultValue: 0);

    Coordinates myCoordinates;
    if (savedLat != null && savedLong != null) {
      myCoordinates = Coordinates(savedLat, savedLong);
    } else {
      myCoordinates = Coordinates(30.0444, 31.2357);
    }

    _calculatePrayers(myCoordinates);

    if (!kIsWeb) {
      await NotificationHelper.requestPermissions();
      await scheduleWeeklyPrayers();
      await requestBatteryExemption();
      _updateLocationSilently();
    }
  }

  //calculate prayer_times , hijri
  void _calculatePrayers(Coordinates coords) {
    final params = _getCalculationMethod(calculationMethodIndex);
    params.madhab = Madhab.shafi;
    params.adjustments = PrayerAdjustments(
      fajr: fajrAdjust,
      sunrise: sunriseAdjust,
      dhuhr: dhuhrAdjust,
      asr: asrAdjust,
      maghrib: maghribAdjust,
      isha: ishaAdjust,
    );
    prayerTimes = PrayerTimes.today(coords, params);

    todayHijri = HijriCalendar.fromDate(
      DateTime.now().add(Duration(days: hijriOffset)),
    );
    _updateTimeLogic();

    if (timer == null || !timer!.isActive) {
      timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
        _updateTimeLogic();
      });
    }
  }

  //update location
  Future<void> _updateLocationSilently() async {
    try {
      var position = await UserLocation().getUserLocation();
      box.put('lat', position.latitude);
      box.put('lng', position.longitude);

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        cityName =
            placemarks[0].locality ??
            placemarks[0].subAdministrativeArea ??
            "موقع غير معروف";
        box.put('cityName', cityName);
      }

      var newCoordinates = Coordinates(position.latitude, position.longitude);
      _calculatePrayers(newCoordinates);
    } catch (e) {
      print("GPS Error: $e");
    }
  }

  // determine Time remaining , next prayer name , next prayer icon , countdown text
  void _updateTimeLogic() {
    if (prayerTimes != null) {
      final next = prayerTimes!.nextPrayer();
      if (next != Prayer.none) {
        final nextTime = prayerTimes!.timeForPrayer(next);
        final now = DateTime.now();
        nextPrayerName = getPrayerNameInArabic(next);
        nextPrayerIcon = getIconNextPrayer(next);
        timeRemaining = nextTime!.difference(now);
        countdownText = formatDuration(timeRemaining);
      } else {
        nextPrayerName = "فجر الغد";
        countdownText = "--:--:--";
        nextPrayerIcon = 0;
      }

      emit(
        PrayerState(
          prayerTimes: prayerTimes,
          todayHijri: todayHijri,
          cityName: cityName,
          hijriOffset: hijriOffset,
          countdownText: countdownText,
          nextPrayerName: nextPrayerName,
          nextPrayerIcon: nextPrayerIcon,
          calculationMethodIndex: calculationMethodIndex,
          fontSize: fontSize,
          fajrAdjust: fajrAdjust,
          sunriseAdjust: sunriseAdjust,
          dhuhrAdjust: dhuhrAdjust,
          asrAdjust: asrAdjust,
          maghribAdjust: maghribAdjust,
          ishaAdjust: ishaAdjust,
        ),
      );
    }
  }

  void increaseHijriOffset() {
    hijriOffset++;
    box.put('hijriOffset', hijriOffset);
    setupPrayerTimes();
  }

  void decreaseHijriOffset() {
    hijriOffset--;
    box.put('hijriOffset', hijriOffset);
    setupPrayerTimes();
  }

  void changeCalculationMethod(int index) {
    calculationMethodIndex = index;
    box.put('calculationMethodIndex', index);
    setupPrayerTimes();
  }

  CalculationParameters _getCalculationMethod(int index) {
    switch (index) {
      case 0:
        return CalculationMethod.egyptian.getParameters();
      case 1:
        return CalculationMethod.umm_al_qura.getParameters();
      case 2:
        return CalculationMethod.muslim_world_league.getParameters();
      default:
        return CalculationMethod.egyptian.getParameters();
    }
  }

  void editFontSize(int fontSize) {
    this.fontSize = fontSize;
    box.put('fontSize', fontSize);
    setupPrayerTimes();
  }

  void changePrayerAdjustments(Prayer prayerName, int value) {
    switch (prayerName) {
      case Prayer.fajr:
        fajrAdjust = value;
        box.put("fajrAdjust", fajrAdjust);
        break;
      case Prayer.sunrise:
        sunriseAdjust = value;
        box.put("sunriseAdjust", sunriseAdjust);
        break;
      case Prayer.dhuhr:
        dhuhrAdjust = value;
        box.put("dhuhrAdjust", dhuhrAdjust);
        break;
      case Prayer.asr:
        asrAdjust = value;
        box.put("asrAdjust", asrAdjust);
        break;
      case Prayer.maghrib:
        maghribAdjust = value;
        box.put("maghribAdjust", maghribAdjust);
        break;
      case Prayer.isha:
        ishaAdjust = value;
        box.put("ishaAdjust", ishaAdjust);
        break;
      default:
        break;
    }
    setupPrayerTimes();
  }

  Future<void> scheduleWeeklyPrayers() async {
    await NotificationHelper.cancelAll();

    final now = DateTime.now();

    for (int i = 0; i < 7; i++) {
      final targetDate = now.add(Duration(days: i));

      final coords = Coordinates(
        box.get('lat', defaultValue: 30.0444) as double,
        box.get('lng', defaultValue: 31.2357) as double,
      );

      final params = _getCalculationMethod(calculationMethodIndex);
      params.madhab = Madhab.shafi;
      params.adjustments = PrayerAdjustments(
        fajr: fajrAdjust,
        sunrise: sunriseAdjust,
        dhuhr: dhuhrAdjust,
        asr: asrAdjust,
        maghrib: maghribAdjust,
        isha: ishaAdjust,
      );

      final pTimes = PrayerTimes(
        coords,
        DateComponents.from(targetDate),
        params,
      );

      int baseId = (targetDate.month * 1000) + (targetDate.day * 10);

      await _scheduleSinglePrayer(baseId + 1, "الفجر", pTimes.fajr.toLocal());
      await _scheduleSinglePrayer(baseId + 2, "الظهر", pTimes.dhuhr.toLocal());
      await _scheduleSinglePrayer(baseId + 3, "العصر", pTimes.asr.toLocal());
      await _scheduleSinglePrayer(
        baseId + 4,
        "المغرب",
        pTimes.maghrib.toLocal(),
      );
      await _scheduleSinglePrayer(baseId + 5, "العشاء", pTimes.isha.toLocal());
    }
  }

  Future<void> _scheduleSinglePrayer(
    int id,
    String prayerName,
    DateTime prayerTime,
  ) async {
    if (prayerTime.isAfter(DateTime.now())) {
      String bodyText = " حان الآن موعد أذان $prayerName";

      await NotificationHelper.schedulePrayer(
        id: id,
        title: "صلاة $prayerName",
        body: bodyText,
        scheduledTime: prayerTime,
      );
    }
  }

  Future<void> requestBatteryExemption() async {
    bool isIgnored = await Permission.ignoreBatteryOptimizations.isGranted;

    if (!isIgnored) {
      await Permission.ignoreBatteryOptimizations.request();
    }
  }
}
