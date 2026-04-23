part of 'sebha_cubit.dart';

@immutable
class SebhaState {
  final int counter;
  int totalCounter;
  final int currentZikr;

  SebhaState({
    this.counter = -1,
    this.totalCounter = -1,
    this.currentZikr = 0,
  });

  final List<String> zikr = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
    "استغفر الله",
    "لا حول ولا قوة إلا بالله",
    "سبحان الله وبحمده سبحان الله العظيم",
    "اللهم صل وسلم على نبينا محمد",
  ];
}

final class SebhaInitial extends SebhaState {
}
