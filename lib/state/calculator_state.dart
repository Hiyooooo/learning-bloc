enum CalculatorOperation { tambah, kurang, kali, bagi }

class CalculatorState {
  final String a;
  final String b;
  final String hasil;

  const CalculatorState({
    required this.a,
    required this.b,
    required this.hasil,
  });

  factory CalculatorState.initial() =>
      const CalculatorState(a: '', b: '', hasil: '');

  CalculatorState copyWith({String? a, String? b, String? hasil}) {
    return CalculatorState(
      a: a ?? this.a,
      b: b ?? this.b,
      hasil: hasil ?? this.hasil,
    );
  }
}
