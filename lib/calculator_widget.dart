import 'package:flutter/material.dart';
import 'calculator.dart';

class CalculatorWidget extends StatefulWidget {
  const CalculatorWidget({super.key});

  @override
  State<CalculatorWidget> createState() => _CalculatorWidgetState();
}

class _CalculatorWidgetState extends State<CalculatorWidget> {
  final _controllerA = TextEditingController();
  final _controllerB = TextEditingController();
  String _result = '';

  void _calculate() {
    final a = double.tryParse(_controllerA.text) ?? 0;
    final b = double.tryParse(_controllerB.text) ?? 0;
    final calc = Calculator();
    setState(() {
      _result = calc.add(a, b).toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const Key('inputA'),
            controller: _controllerA,
            decoration: const InputDecoration(labelText: 'Число A'),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('inputB'),
            controller: _controllerB,
            decoration: const InputDecoration(labelText: 'Число B'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            key: const Key('addButton'),
            onPressed: _calculate,
            child: const Text('Додати'),
          ),
          const SizedBox(height: 16),
          Text('Результат: $_result', key: const Key('resultText')),
        ],
      ),
    );
  }
}