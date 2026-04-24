import 'dart:math';
import '../models/calculator_mode.dart';

class ExpressionParser {
  final AngleMode mode;

  ExpressionParser({required this.mode});

  double evaluate(String expr) {
    expr = expr.trim();

    // ===============================
    // 🔥 PROGRAMMER MODE (BITWISE)
    // ===============================

    // AND
    if (expr.contains('AND')) {
      final parts = expr.split('AND');
      int a = _parseHex(parts[0]);
      int b = _parseHex(parts[1]);
      return (a & b).toDouble();
    }

    // OR
    if (expr.contains('OR')) {
      final parts = expr.split('OR');
      int a = _parseHex(parts[0]);
      int b = _parseHex(parts[1]);
      return (a | b).toDouble();
    }

    // XOR
    if (expr.contains('XOR')) {
      final parts = expr.split('XOR');
      int a = _parseHex(parts[0]);
      int b = _parseHex(parts[1]);
      return (a ^ b).toDouble();
    }

    // NOT
    if (expr.startsWith('NOT')) {
      final value = expr.replaceFirst('NOT', '').trim();
      int a = _parseHex(value);
      return (~a).toDouble();
    }

    // ===============================
    // 🔥 NORMAL CALC
    // ===============================

    expr = expr.replaceAll('×', '*');
    expr = expr.replaceAll('÷', '/');

    expr = expr.replaceAll('π', pi.toString());
    expr = expr.replaceAll('e', e.toString());

    return _handleFunctions(expr);
  }

  // ===============================
  // 🔥 HEX PARSER
  // ===============================
  int _parseHex(String input) {
    input = input.trim();

    if (input.startsWith('0x') || input.startsWith('0X')) {
      return int.parse(input.substring(2), radix: 16);
    }

    return int.parse(input);
  }

  // ===============================
  // 🔥 SCIENTIFIC
  // ===============================
  double _handleFunctions(String expr) {
    expr = expr.replaceAllMapped(RegExp(r'sin\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return sin(_angle(v)).toString();
    });

    expr = expr.replaceAllMapped(RegExp(r'cos\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return cos(_angle(v)).toString();
    });

    expr = expr.replaceAllMapped(RegExp(r'tan\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return tan(_angle(v)).toString();
    });

    expr = expr.replaceAllMapped(RegExp(r'sqrt\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return sqrt(v).toString();
    });

    expr = expr.replaceAllMapped(RegExp(r'log\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return (log(v) / ln10).toString();
    });

    expr = expr.replaceAllMapped(RegExp(r'ln\((.*?)\)'), (m) {
      final v = double.parse(m[1]!);
      return log(v).toString();
    });

    return _basicEval(expr);
  }

  double _angle(double v) {
    return mode == AngleMode.deg ? v * pi / 180 : v;
  }

  // ===============================
  // 🔥 BASIC MATH
  // ===============================
  double _basicEval(String expr) {
    final tokens = expr.split(RegExp(r'(?<=[-+*/()])|(?=[-+*/()])'));

    List<double> values = [];
    List<String> ops = [];

    for (var t in tokens) {
      t = t.trim();
      if (t.isEmpty) continue;

      if (double.tryParse(t) != null) {
        values.add(double.parse(t));
      } else if (t == '(') {
        ops.add(t);
      } else if (t == ')') {
        while (ops.last != '(') {
          _apply(values, ops.removeLast());
        }
        ops.removeLast();
      } else {
        while (ops.isNotEmpty && _priority(ops.last) >= _priority(t)) {
          _apply(values, ops.removeLast());
        }
        ops.add(t);
      }
    }

    while (ops.isNotEmpty) {
      _apply(values, ops.removeLast());
    }

    return values.last;
  }

  int _priority(String op) {
    if (op == '+' || op == '-') return 1;
    if (op == '*' || op == '/') return 2;
    return 0;
  }

  void _apply(List<double> values, String op) {
    final b = values.removeLast();
    final a = values.removeLast();

    switch (op) {
      case '+':
        values.add(a + b);
        break;
      case '-':
        values.add(a - b);
        break;
      case '*':
        values.add(a * b);
        break;
      case '/':
        values.add(a / b);
        break;
    }
  }
}