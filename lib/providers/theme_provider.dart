import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  ThemeData get light => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1E1E1E),
          secondary: Color(0xFF424242),
          tertiary: Color(0xFFFF6B6B),
        ),
      );

  ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF121212),
          secondary: Color(0xFF2C2C2C),
          tertiary: Color(0xFF4ECDC4),
        ),
      );

  ThemeProvider() {
    _load();
  }

  void setMode(ThemeMode m) {
    _mode = m;
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    p.setString('theme', _mode.name);
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final v = p.getString('theme');

    if (v != null) {
      _mode = ThemeMode.values.firstWhere(
        (e) => e.name == v,
        orElse: () => ThemeMode.system,
      );
      notifyListeners();
    }
  }
}