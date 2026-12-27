import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sakina/constants/colors.dart';

class ThemeModeSelector extends StatelessWidget {
  const ThemeModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('settingBox');
    final selected = box.get('themeMode', defaultValue: 'system');
    Widget option(String value, String label, IconData icon) {
      final active = selected == value;
      return Expanded(
        child: GestureDetector(
          onTap: () => box.put('themeMode', value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFF1F6152)
                  : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: active ? const Color(0xFFE6B84C) : AppColors.border,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  color: active
                      ? const Color(0xFFE6B84C)
                      : AppColors.textSecondary,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: active ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        option('light', 'نهاري', Icons.light_mode_rounded),
        option('dark', 'ليلي', Icons.dark_mode_rounded),
        option('system', 'تلقائي', Icons.brightness_auto_rounded),
      ],
    );
  }
}
