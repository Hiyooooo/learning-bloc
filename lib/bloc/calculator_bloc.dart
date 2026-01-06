import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_bloc_1/event/calculator_event.dart';
import 'package:practice_bloc_1/state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorState.initial()) {
    on<SetA>((e, emit) => emit(state.copyWith(a: e.a)));
    on<SetB>((e, emit) => emit(state.copyWith(b: e.b)));

    on<Reset>((e, emit) => emit(CalculatorState.initial()));

    on<Hitung>((e, emit) {
      final a = double.tryParse(state.a);
      final b = double.tryParse(state.b);

      if (a == null || b == null) {
        emit(state.copyWith(hasil: 'Input tidak boleh kosong'));
        return;
      }

      double res;
      switch (e.op) {
        case CalculatorOperation.tambah:
          res = a + b;
          break;
        case CalculatorOperation.kurang:
          res = a - b;
          break;
        case CalculatorOperation.kali:
          res = a * b;
          break;
        case CalculatorOperation.bagi:
          if (b == 0) {
            emit(state.copyWith(hasil: 'Tidak bisa dibagi 0'));
            return;
          }
          res = a / b;
          break;
      }

      emit(state.copyWith(hasil: res.toString()));
    });
  }
}
