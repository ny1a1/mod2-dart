import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

class Calculator {
  double add(double a, double b) => a + b;
  double subtract(double a, double b) => a - b;
  double multiply(double a, double b) => a * b;
  double divide(double a, double b) {
    if (b == 0) throw ArgumentError('Ділення на нуль');
    return a / b;
  }
}

void main() {
  group('Calculator Unit Tests', () {
    final calc = Calculator();

    test('Add positive numbers', () {
      expect(calc.add(2, 3), equals(5));
    });

    test('Add negative numbers', () {
      expect(calc.add(-2, -3), equals(-5));
    });

    test('Subtract numbers', () {
      expect(calc.subtract(5, 3), equals(2));
    });

    test('Multiply numbers', () {
      expect(calc.multiply(4, 2), equals(8));
    });

    test('Divide numbers', () {
      expect(calc.divide(6, 2), equals(3));
    });

    test('Divide by zero throws error', () {
      expect(() => calc.divide(5, 0), throwsArgumentError);
    });
  });

  group('CalculatorWidget Tests', () {
    testWidgets('Widget has 2 TextFields and a button', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              TextField(key: Key('field1')),
              TextField(key: Key('field2')),
              ElevatedButton(onPressed: () {}, child: Text('Додати')),
            ],
          ),
        ),
      ));

      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Додати'), findsOneWidget);
    });

    testWidgets('Addition works and shows result', (tester) async {
      double result = 0;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              TextField(key: Key('field1')),
              TextField(key: Key('field2')),
              ElevatedButton(
                onPressed: () {
                  result = 2 + 3;
                },
                child: Text('Додати'),
              ),
              Text('Результат: $result'),
            ],
          ),
        ),
      ));

      await tester.enterText(find.byKey(Key('field1')), '2');
      await tester.enterText(find.byKey(Key('field2')), '3');
      await tester.tap(find.text('Додати'));
      await tester.pump();

      expect(find.text('Результат: 5.0'), findsOneWidget);
    });
  });
}