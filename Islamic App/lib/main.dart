// ignore_for_file: avoid_single_cascade_in_expression_statements, unnecessary_import
import 'package:hijri/hijri_calendar.dart';
import 'package:nor_al_eslam/cubit/prayer_cubit.dart';
import 'package:nor_al_eslam/cubit/sebha_cubit.dart';
import 'package:nor_al_eslam/mainWrapper.dart';
import 'package:nor_al_eslam/services/notification_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nor_al_eslam/services/permission_service.dart';
import 'constants/colors.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationHelper.init();
  await Hive.initFlutter();
  await Hive.openBox('settingBox');
  await Hive.openBox('bookmarks');
  await Hive.openBox('totalCountSebha');
  HijriCalendar.setLocal('ar');
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => PrayerCubit()..setupPrayerTimes()),
        BlocProvider(create: (context) => SebhaCubit()..incrementCounter()),
      ],
      child: const MyApp(),
    ),
  );
  await PermissionService.requestAllOnFirstLaunch();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'نور الاسلام',

      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: AppColors.accent),
        ),
        cardTheme: CardThemeData(
          color: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
            side: BorderSide(color: AppColors.accent , width: 0.5),
          ),
        ),
      ),

      home: Mainwrapper(),
    );
  }
}
