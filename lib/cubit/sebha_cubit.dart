import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';

part 'sebha_state.dart';

class SebhaCubit extends Cubit<SebhaState> {
  SebhaCubit() : super(const SebhaState()) {
    emit(SebhaState(totalCounter: _currentTotal()));
  }

  static const Duration resetPeriod = Duration(days: 3);

  Box get _box => Hive.box('totalCountSebha');

  int _currentTotal() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final int? start = _box.get('periodStart');
    if (start == null) {
      _box.put('periodStart', now);
    } else if (now - start >= resetPeriod.inMilliseconds) {
      _box.put('periodStart', now);
      _box.put('totalCount', 0);
    }
    final int total = _box.get('totalCount', defaultValue: 0);
    return total < 0 ? 0 : total;
  }

  void selectZikr(int index) {
    emit(SebhaState(currentZikr: index, totalCounter: _currentTotal()));
  }

  void incrementCounter() {
    final total = _currentTotal() + 1;
    final next = state.counter + 1;
    _box.put('totalCount', total);
    next == 33 ? HapticFeedback.heavyImpact() : HapticFeedback.lightImpact();
    emit(SebhaState(counter: next % 33, totalCounter: total, currentZikr: state.currentZikr));
  }
}
