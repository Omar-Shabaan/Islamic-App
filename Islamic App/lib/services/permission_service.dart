import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:permission_handler/permission_handler.dart';

import 'notification_helper.dart';

class PermissionService {
  static final _box = Hive.box('settingBox');

  static Future<void> requestAllOnFirstLaunch() async {
    if (kIsWeb) return;

    final bool alreadyAsked = _box.get('permissionsAsked', defaultValue: false);
    if (alreadyAsked) return;

    await NotificationHelper.requestPermissions();

    await Permission.location.request();

    await _requestBatteryOptimization();

    await Permission.systemAlertWindow.request();

    _box.put('permissionsAsked', true);
  }

  static Future<void> _requestBatteryOptimization() async {
    try {
      bool isIgnored =
          await Permission.ignoreBatteryOptimizations.isGranted;
      if (!isIgnored) {
        const AndroidIntent intent = AndroidIntent(
          action: 'android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS',
          data: 'package:nor_al_eslam', 
        );
        await intent.launch();
      }
    } catch (e) {
      await Permission.ignoreBatteryOptimizations.request();
    }
  }
}