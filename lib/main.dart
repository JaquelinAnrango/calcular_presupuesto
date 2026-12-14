import 'package:flutter/material.dart';
import 'trip_budget_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Presupuesto de Viaje',
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 37, 157, 204),
        useMaterial3: true,
      ),
      home: const TripBudgetScreen(),
    );
  }
}