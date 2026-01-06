import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/calculator_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

import '../widgets/widget_button.dart';
import '../widgets/widget_textfield.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }

  Widget opBtn(BuildContext ctx, String label, CalculatorOperation op) {
    return Expanded(
      child: WidgetButton(
        label: label,
        onPressed: () => ctx.read<CalculatorBloc>().add(Hitung(op)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CalculatorBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text('Calculator Simple')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocListener<CalculatorBloc, CalculatorState>(
          listener: (context, state) {
            if (state.a.isEmpty && state.b.isEmpty && state.hasil.isEmpty) {
              _aController.clear();
              _bController.clear();
              FocusScope.of(context).unfocus();
            }
          },
          child: BlocBuilder<CalculatorBloc, CalculatorState>(
            builder: (context, state) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: WidgetTextField(
                          hint: 'ANGKA 1',
                          controller: _aController,
                          onChanged: (v) => bloc.add(SetA(v)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: WidgetTextField(
                          hint: 'ANGKA 2',
                          controller: _bController,
                          onChanged: (v) => bloc.add(SetB(v)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      opBtn(context, '+', CalculatorOperation.tambah),
                      const SizedBox(width: 10),
                      opBtn(context, '-', CalculatorOperation.kurang),
                      const SizedBox(width: 10),
                      opBtn(context, 'x', CalculatorOperation.kali),
                      const SizedBox(width: 10),
                      opBtn(context, '/', CalculatorOperation.bagi),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(border: Border.all(width: 2)),
                      child: Column(
                        children: [
                          const Text(
                            'HASIL',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Center(
                              child: Text(
                                state.hasil,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: WidgetButton(
                      label: 'reset',
                      onPressed: () => bloc.add(Reset()),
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
