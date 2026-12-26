import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';

part 'sebha_state.dart';

class SebhaCubit extends Cubit<SebhaState> {
  SebhaCubit() : super(SebhaInitial());

  void incrementCounter() {
    var box = Hive.box('totalCountSebha');
    if (box.get('totalCount') == null) {
      box.put('totalCount', state.totalCounter);
    }
    state.totalCounter = box.get('totalCount');
    if (state.totalCounter == 1000) {
      state.totalCounter = 0;
    }
    if (state.counter == 32) {
      HapticFeedback.heavyImpact();
      emit(
        SebhaState(
          counter: 0,
          totalCounter: state.totalCounter + 1,
          currentZikr: (state.currentZikr + 1) % state.zikr.length,
        ),
      );
      box.put('totalCount', state.totalCounter);
    } else {
      emit(
        SebhaState(
          counter: state.counter + 1,
          totalCounter: state.totalCounter + 1,
          currentZikr: state.currentZikr,
        ),
      );
      HapticFeedback.lightImpact();
      box.put('totalCount', state.totalCounter);
    }
  }
}
