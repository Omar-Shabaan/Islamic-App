import 'package:sakina/widgets/app_ui.dart';
// ignore_for_file: deprecated_member_use, sized_box_for_whitespace

import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/sebha_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سبحة الأذكار")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: SebhaState.zikr.length,
        itemBuilder: (context, index) => AppCard(
          onTap: () {
            context.read<SebhaCubit>().selectZikr(index);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SebhaCounterScreen()),
            );
          },
          child: Row(
            children: [
              CrescentBadge(child: Text('${index + 1}')),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  SebhaState.zikr[index],
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.6,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

class SebhaCounterScreen extends StatelessWidget {
  const SebhaCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سبحة الأذكار")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<SebhaCubit, SebhaState>(
            builder: (context, state) {
              return Column(
                children: [
                  Text(
                    "المجموع: ${state.totalCounter}",
                    style: TextStyle(
                      fontSize: 22,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    SebhaState.zikr[state.currentZikr],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      height: 1.7,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 28),
                  GestureDetector(
                    onTap: () => context.read<SebhaCubit>().incrementCounter(),
                    child: Container(
                      width: 270,
                      height: 270,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: kEmerald,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x551F6152),
                            blurRadius: 34,
                            offset: Offset(0, 14),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox.square(
                            dimension: 236,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(end: state.counter / 33),
                              duration: const Duration(milliseconds: 220),
                              builder: (context, value, _) =>
                                  CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 12,
                                    strokeCap: StrokeCap.round,
                                    color: kGold,
                                    backgroundColor: Colors.white12,
                                  ),
                            ),
                          ),
                          Text(
                            "${state.counter}/33",
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
