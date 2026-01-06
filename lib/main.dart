import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_bloc_1/bloc/calculator_bloc.dart';
import 'package:practice_bloc_1/pages/calculator_page.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => CalculatorBloc(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CalculatorPage(),
      ),
    ),
  );
}
