import '../state/calculator_state.dart';

abstract class CalculatorEvent {}

class SetA extends CalculatorEvent {
  final String a;
  SetA(this.a);
}

class SetB extends CalculatorEvent {
  final String b;
  SetB(this.b);
}

class Hitung extends CalculatorEvent {
  final CalculatorOperation op;
  Hitung(this.op);
}

class Reset extends CalculatorEvent {}
