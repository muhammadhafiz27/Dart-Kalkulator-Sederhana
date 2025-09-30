import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Kalkulator Sederhana'),
        ),
        body: const CalculatorForm(),
      ),
    );
  }
}

class CalculatorForm extends StatefulWidget {
  const CalculatorForm({super.key});

  @override
  State<CalculatorForm> createState() => _CalculatorFormState();
}

class _CalculatorFormState extends State<CalculatorForm> {
  final _number1Controller = TextEditingController();
  final _number2Controller = TextEditingController();
  String _result = "";

  @override
  void dispose() {
    _number1Controller.dispose();
    _number2Controller.dispose();
    super.dispose();
  }

  void _calculate(String operation) {
    setState(() {
      try {
        final double number1 = double.parse(_number1Controller.text);
        final double number2 = double.parse(_number2Controller.text);
        double calculatedResult;

        switch (operation) {
          case '+':
            calculatedResult = number1 + number2;
            break;
          case '-':
            calculatedResult = number1 - number2;
            break;
          case '*':
            calculatedResult = number1 * number2;
            break;
          case '/':
            if (number2 != 0) {
              calculatedResult = number1 / number2;
            } else {
              _result = "Tidak bisa dibagi nol!";
              return;
            }
            break;
          default:
            _result = "Operasi tidak valid";
            return;
        }
        _result = calculatedResult.toString();
      } catch (e) {
        _result = "Input tidak valid";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _number1Controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Angka 1',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _number2Controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Angka 2',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                  onPressed: () => _calculate('+'), child: const Text('+')),
              ElevatedButton(
                  onPressed: () => _calculate('-'), child: const Text('-')),
              ElevatedButton(
                  onPressed: () => _calculate('*'), child: const Text('x')),
              ElevatedButton(
                  onPressed: () => _calculate('/'), child: const Text('/')),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Hasil: $_result',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}