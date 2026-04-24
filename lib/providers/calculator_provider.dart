import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';
import '../models/calculation_history.dart';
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

  List<CalculationHistory> _history = [];

  // GETTERS
  String get expr => _expr;
  String get display => _display;
  String get last => _last;
  bool get error => _error;

  CalculatorMode get mode => _mode;
  AngleMode get angle => _angle;

  bool get hasMemory => _memFlag;
  List<CalculationHistory> get history => _history;

  int get precision => _precision;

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

    _history = await StorageService.loadHistory();

    _memFlag = _mem != 0;

    notifyListeners();
  }

  // ================= INPUT =================
  void input(String v) {
    if (_error) {
      _expr = '';
      _error = false;
    }
    _expr += v;
    notifyListeners();
  }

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

  void backspace() {
    if (_expr.isNotEmpty) {
      _expr = _expr.substring(0, _expr.length - 1);
      notifyListeners();
    }
  }

  void toggleSign() {
    if (_expr.startsWith('-')) {
      _expr = _expr.substring(1);
    } else {
      _expr = '-$_expr';
    }
    _display = _expr;
    notifyListeners();
  }

  void addPercentage() {
    final v = double.tryParse(_display) ?? 0;
    _display = _format(v / 100);
    _expr = _display;
    notifyListeners();
  }

  // ================= CALCULATE =================
  void calculate() {
    try {
      final parser = ExpressionParser(mode: _angle);
      final result = parser.evaluate(_expr);

      // 🔥 PROGRAMMER MODE → HEX
      if (_mode == CalculatorMode.programmer) {
        _display =
            "0x${result.toInt().toRadixString(16).toUpperCase()}";
      } else {
        _display = _format(result);
      }

      final item = CalculationHistory(
        expr: _expr,
        value: _display,
        time: DateTime.now(),
      );

      _history.insert(0, item);

      if (_history.length > _historyLimit) {
        _history.removeLast();
      }

      StorageService.saveHistory(_history);

      _last = _display;

      // 🔥 CHAIN CALC
      _expr = _display;
    } catch (_) {
      _display = "Error";
      _error = true;
      _expr = '';
    }

    notifyListeners();
  }

  String _format(double v) {
    return v
        .toStringAsFixed(_precision)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  // ================= MEMORY =================

  double _parseDisplay() {
    if (_display.startsWith('0x')) {
      return int.parse(_display.substring(2), radix: 16).toDouble();
    }
    return double.tryParse(_display) ?? 0;
  }

  void memoryAdd() {
    final v = _parseDisplay();
    _mem += v;
    _memFlag = true;
    StorageService.saveMemory(_mem);
    notifyListeners();
  }

  void memorySubtract() {
    final v = _parseDisplay();
    _mem -= v;
    _memFlag = true;
    StorageService.saveMemory(_mem);
    notifyListeners();
  }

  void memoryRecall() {
    if (_mode == CalculatorMode.programmer) {
      _display =
          "0x${_mem.toInt().toRadixString(16).toUpperCase()}";
    } else {
      _display = _format(_mem);
    }

    _expr = _display;
    notifyListeners();
  }

  void memoryClear() {
    _mem = 0;
    _memFlag = false;
    StorageService.saveMemory(0);
    notifyListeners();
  }

  // ================= MODE =================
  void setMode(CalculatorMode m) {
    _mode = m;
    clear();
    notifyListeners();
  }

  void toggleAngle() {
    _angle =
        _angle == AngleMode.deg ? AngleMode.rad : AngleMode.deg;
    StorageService.saveAngleMode(_angle.name);
    notifyListeners();
  }
}