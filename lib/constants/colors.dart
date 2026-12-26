import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static bool isDark = true;

  static Color _pick(int dark, int light) => Color(isDark ? dark : light);

  static Color get accent => _pick(0xFFD4AF5A, 0xFF8A6410);
  static Color get background => _pick(0xFF0E1513, 0xFFF6F7F3);
  static Color get cardBackground => _pick(0xFF172220, 0xFFFFFFFF);
  static Color get border => _pick(0xFF263431, 0xFFE2E6DF);
  static Color get textPrimary => _pick(0xFFEDEAE2, 0xFF17231F);
  static Color get textSecondary => _pick(0xFF9BA8A3, 0xFF586861);
  static Color get icons => _pick(0xFFD4AF5A, 0xFF8A6410);
  static Color get error => _pick(0xFFE5736B, 0xFFA32D25);
  static const Color primary = Color(0xFF24463D);
}
