import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/calculator_mode.dart';
import '../providers/calculator_provider.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  static const basic = [
    ['C', 'CE', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['±', '0', '.', '='],
  ];

  static const scientific = [
    ['sin', 'cos', 'tan', 'ln', 'log'],
    ['x²', '√', '(', ')', 'π'],
    ['MC', '7', '8', '9', '×'],
    ['MR', '4', '5', '6', '-'],
    ['M+', '1', '2', '3', '+'],
    ['M-', '±', '0', '.', '='],
  ];

  static const programmer = [
    ['HEX', 'DEC', 'OCT', 'BIN'],
    ['AND', 'OR', 'XOR', 'NOT'],
    ['7', '8', '9', '÷'],
    ['4', '5', '6', '×'],
    ['1', '2', '3', '-'],
    ['0', '=', '+', '^'],
  ];

  List<List<String>> _grid(CalculatorMode m) {
    switch (m) {
      case CalculatorMode.basic:
        return basic;
      case CalculatorMode.scientific:
        return scientific;
      case CalculatorMode.programmer:
        return programmer;
    }
  }

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();

    final grid = _grid(calc.mode);
    final flat = grid.expand((e) => e).toList();

    return GridView.count(
      crossAxisCount: grid.first.length,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: flat.map((label) {
        return CalculatorButton(
          label: label,
          onPressed: () => _tap(calc, label),
        );
      }).toList(),
    );
  }

  void _tap(CalculatorProvider c, String v) {
    switch (v) {
      case '=':
        c.calculate();
        break;

      case 'C':
        c.clear();
        break;

      case 'CE':
        c.backspace();
        break;

      case '±':
        c.toggleSign();
        break;

      case '%':
        c.addPercentage();
        break;

      case 'π':
        c.input('π');
        break;

      case 'x²':
        c.input('^2');
        break;

      case '√':
        c.input('sqrt(');
        break;

      case 'sin':
      case 'cos':
      case 'tan':
      case 'ln':
      case 'log':
        c.input('$v(');
        break;

      // MEMORY
      case 'M+':
        c.memoryAdd();
        break;
      case 'M-':
        c.memorySubtract();
        break;
      case 'MR':
        c.memoryRecall();
        break;
      case 'MC':
        c.memoryClear();
        break;

      // PROGRAMMER
      case 'AND':
        c.input('&');
        break;
      case 'OR':
        c.input('|');
        break;
      case 'XOR':
        c.input('^');
        break;
      case 'NOT':
        c.input('~');
        break;

      default:
        c.input(v);
    }
  }
}