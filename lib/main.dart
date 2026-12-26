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
import 'constants/app_theme.dart';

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
        BlocProvider(create: (context) => SebhaCubit()),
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
    return ValueListenableBuilder(
      valueListenable: Hive.box('settingBox').listenable(keys: ['themeMode']),
      builder: (context, box, _) {
        final saved = box.get('themeMode', defaultValue: 'system');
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
          theme: AppTheme.build(Brightness.light),
          darkTheme: AppTheme.build(Brightness.dark),
          themeMode: ThemeMode.values.byName(saved as String),
          themeAnimationDuration: Duration.zero,
          builder: (context, child) => ThemeSync(
            brightness: Theme.of(context).brightness,
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.noScaling,
                boldText: false,
              ),
              child: child!,
            ),
          ),
          home: const Mainwrapper(),
        );
      },
    );
  }
}

class ThemeSync extends StatefulWidget {
  final Brightness brightness;
  final Widget child;

  const ThemeSync({super.key, required this.brightness, required this.child});

  @override
  State<ThemeSync> createState() => _ThemeSyncState();
}

class _ThemeSyncState extends State<ThemeSync> {
  @override
  void didUpdateWidget(ThemeSync oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.brightness != widget.brightness) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _rebuild(context as Element);
      });
    }
  }

  void _rebuild(Element element) {
    element.markNeedsBuild();
    element.visitChildren(_rebuild);
  }

  @override
  Widget build(BuildContext context) {
    AppColors.isDark = widget.brightness == Brightness.dark;
    return widget.child;
  }
}
