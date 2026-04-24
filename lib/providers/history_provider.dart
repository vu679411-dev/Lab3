import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';
import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';
import '../services/storage_service.dart';
import '../utils/expression_parser.dart';

class CalculatorProvider extends ChangeNotifier {
  String _expr = '';
  String _display = '0';
  String _last = '';

  CalculatorMode _mode = CalculatorMode.basic;
  AngleMode _angle = AngleMode.deg;

  double _mem = 0;
  bool _memFlag = false;

  int _precision = 6;
  int _historyLimit = 50;

  bool _error = false;

  CalculationHistory? _cache;

  // GETTERS
  String get expr => _expr;
  String get display => _display;
  String get last => _last;

  CalculatorMode get mode => _mode;
  AngleMode get angle => _angle;

  bool get hasMemory => _memFlag;
  CalculationHistory? get cache => _cache;

  int get precision => _precision;
  int get historyLimit => _historyLimit;

  bool get haptic => true;
  bool get sound => false;

  CalculatorProvider() {
    _boot();
  }

  Future<void> _boot() async {
    _mem = await StorageService.loadMemory();

    final ang = await StorageService.loadAngleMode();
    _angle = ang == 'rad' ? AngleMode.rad : AngleMode.deg;

    final s = await StorageService.loadSettings();
    _precision = s.precision;
    _historyLimit = s.historyLimit;

    notifyListeners();
  }

  // INPUT
  void input(String v) {
    if (_error) {
      _expr = '';
      _error = false;
    }
    _expr += v;
    notifyListeners();
  }

  void addToExpression(String v) => input(v);

  void setExpression(String v) {
    _expr = v;
    _display = v;
    notifyListeners();
  }

  void clear() {
    _expr = '';
    _display = '0';
    _error = false;
    notifyListeners();
  }

  void clearEntry() {
    _expr = '';
    notifyListeners();
  }

  void backspace() {
    if (_expr.isNotEmpty) {
      _expr = _expr.substring(0, _expr.length - 1);
      notifyListeners();
    }
  }

  void toggleSign() {
    if (_display.startsWith('-')) {
      _display = _display.substring(1);
    } else {
      _display = '-$_display';
    }
    notifyListeners();
  }

  void addPercentage() {
    final v = double.tryParse(_display) ?? 0;
    _display = (v / 100).toString();
    notifyListeners();
  }

  // CALCULATE
  void calculate() {
    try {
      final parser = ExpressionParser(mode: _angle);
      final result = parser.evaluate(_expr);

      _display = result.toStringAsFixed(_precision);

      _cache = CalculationHistory(
        expr: _expr,
        value: _display,
        time: DateTime.now(),
      );

      _last = _display;
      _expr = '';
    } catch (_) {
      _display = "Error";
      _error = true;
      _expr = '';
    }

    notifyListeners();
  }

  // MEMORY
  void memoryAdd() {
    _mem += double.tryParse(_display) ?? 0;
    StorageService.saveMemory(_mem);
  }

  void memorySubtract() {
    _mem -= double.tryParse(_display) ?? 0;
    StorageService.saveMemory(_mem);
  }

  void memoryRecall() {
    _expr = _mem.toString();
    _display = _expr;
    notifyListeners();
  }

  void memoryClear() {
    _mem = 0;
    StorageService.saveMemory(0);
  }

  // MODE
  void setMode(CalculatorMode m) {
    _mode = m;
    clear();
  }

  void toggleAngle() {
    _angle = _angle == AngleMode.deg ? AngleMode.rad : AngleMode.deg;
    StorageService.saveAngleMode(_angle.name);
    notifyListeners();
  }
}