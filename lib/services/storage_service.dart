import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';

class StorageService {
  static const _kHistory = 'calc_history';
  static const _kSettings = 'calc_settings';
  static const _kMemory = 'calc_memory';
  static const _kAngle = 'calc_angle';

  // ─────────────────────────────
  // HISTORY
  // ─────────────────────────────

  static Future<void> saveHistory(List<CalculationHistory> list) async {
    final prefs = await _db();

    try {
      final data = list.map(_encodeHistory).toList();
      await prefs.setString(_kHistory, jsonEncode(data));
    } catch (_) {
      // tránh crash
    }
  }

  static Future<List<CalculationHistory>> loadHistory() async {
    final prefs = await _db();

    try {
      final raw = prefs.getString(_kHistory);
      if (raw == null || raw.isEmpty) return [];

      final List decoded = jsonDecode(raw);

      return decoded
          .map((e) => _decodeHistory(e))
          .toList()
          .cast<CalculationHistory>();
    } catch (_) {
      return [];
    }
  }

  static Future<void> clearHistory() async {
    final prefs = await _db();
    await prefs.remove(_kHistory);
  }

  // ─────────────────────────────
  // SETTINGS
  // ─────────────────────────────

  static Future<void> saveSettings(CalculatorSettings s) async {
    final prefs = await _db();

    try {
      await prefs.setString(_kSettings, jsonEncode(_encodeSettings(s)));
    } catch (_) {}
  }

  static Future<CalculatorSettings> loadSettings() async {
    final prefs = await _db();

    try {
      final raw = prefs.getString(_kSettings);
      if (raw == null || raw.isEmpty) {
        return const CalculatorSettings();
      }

      return _decodeSettings(jsonDecode(raw));
    } catch (_) {
      return const CalculatorSettings();
    }
  }

  // ─────────────────────────────
  // MEMORY
  // ─────────────────────────────

  static Future<void> saveMemory(double value) async {
    final prefs = await _db();
    await prefs.setDouble(_kMemory, value);
  }

  static Future<double> loadMemory() async {
    final prefs = await _db();
    return prefs.getDouble(_kMemory) ?? 0.0;
  }

  // ─────────────────────────────
  // ANGLE MODE
  // ─────────────────────────────

  static Future<void> saveAngleMode(String mode) async {
    final prefs = await _db();
    await prefs.setString(_kAngle, mode);
  }

  static Future<String> loadAngleMode() async {
    final prefs = await _db();
    return prefs.getString(_kAngle) ?? 'deg';
  }

  // ─────────────────────────────
  // PRIVATE
  // ─────────────────────────────

  static Future<SharedPreferences> _db() =>
      SharedPreferences.getInstance();

  // ─────────────────────────────
  // HISTORY ENCODE / DECODE
  // ─────────────────────────────

  static Map<String, dynamic> _encodeHistory(CalculationHistory h) {
    return {
      'expr': h.expr,
      'value': h.value,
      'time': h.time.toIso8601String(),
    };
  }

  static CalculationHistory _decodeHistory(dynamic json) {
    return CalculationHistory(
      expr: json['expr'] ?? '',
      value: json['value'] ?? '',
      time: DateTime.tryParse(json['time'] ?? '') ?? DateTime.now(),
    );
  }

  // ─────────────────────────────
  // SETTINGS ENCODE / DECODE
  // ─────────────────────────────

  static Map<String, dynamic> _encodeSettings(CalculatorSettings s) {
    return {
      'precision': s.precision,
      'haptic': s.haptic,
      'sound': s.sound,
      'historyLimit': s.historyLimit,
    };
  }

  static CalculatorSettings _decodeSettings(Map<String, dynamic> json) {
    return CalculatorSettings(
      precision: json['precision'] ?? 6,
      haptic: json['haptic'] ?? true,
      sound: json['sound'] ?? false,
      historyLimit: json['historyLimit'] ?? 50,
    );
  }
}