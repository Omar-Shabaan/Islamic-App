import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:sakina/constants/colors.dart';

class FontSizeSlider extends StatefulWidget {
  const FontSizeSlider({super.key});

  @override
  State<FontSizeSlider> createState() => _FontSizeSliderState();
}

class _FontSizeSliderState extends State<FontSizeSlider> {
  double? _drag;

  @override
  Widget build(BuildContext context) {
    final saved = context.select<PrayerCubit, int>((c) => c.state.fontSize);
    final size = _drag?.round() ?? saved;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Uthmanic',
            fontSize: size.toDouble(),
            color: AppColors.textPrimary,
          ),
        ),
        Row(
          children: [
            Text(
              'أ',
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            Expanded(
              child: Slider(
                min: 22,
                max: 36,
                divisions: 7,
                label: '$size',
                value: size.toDouble().clamp(22, 36),
                onChanged: (v) => setState(() => _drag = v),
                onChangeEnd: (v) {
                  context.read<PrayerCubit>().editFontSize(v.round());
                  setState(() => _drag = null);
                },
              ),
            ),
            Text(
              'أ',
              style: TextStyle(fontSize: 28, color: AppColors.textPrimary),
            ),
          ],
        ),
      ],
    );
  }
}

void showFontSizeSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (_) => const Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: FontSizeSlider(),
    ),
  );
}
