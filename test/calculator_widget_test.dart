import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class CalculatorWidget extends StatefulWidget {
  const CalculatorWidget({super.key});

  @override
  State<CalculatorWidget> createState() => _CalculatorWidgetState();
}

class _CalculatorWidgetState extends State<CalculatorWidget> {
  final _controller1 = TextEditingController();
  final _controller2 = TextEditingController();
  double? _result;

  void _addNumbers() {
    final a = double.tryParse(_controller1.text) ?? 0;
    final b = double.tryParse(_controller2.text) ?? 0;
    setState(() {
      _result = a + b;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(key: const Key('field1'), controller: _controller1),
        TextField(key: const Key('field2'), controller: _controller2),
        ElevatedButton(
          key: const Key('addButton'),
          onPressed: _addNumbers,
          child: const Text('Додати'),
        ),
        if (_result != null) Text('Результат: $_result'),
      ],
    );
  }
}

void main() {
  group('CalculatorWidget Tests', () {
    testWidgets('Widget has 2 TextFields and a button', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CalculatorWidget()));

      expect(find.byKey(const Key('field1')), findsOneWidget);
      expect(find.byKey(const Key('field2')), findsOneWidget);
      expect(find.byKey(const Key('addButton')), findsOneWidget);
      expect(find.text('Додати'), findsOneWidget);
    });

    testWidgets('Addition works and shows result', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CalculatorWidget()));

      await tester.enterText(find.byKey(const Key('field1')), '2');
      await tester.enterText(find.byKey(const Key('field2')), '3');
      await tester.tap(find.byKey(const Key('addButton')));
      await tester.pump();

      expect(find.text('Результат: 5.0'), findsOneWidget);
    });
  });
}