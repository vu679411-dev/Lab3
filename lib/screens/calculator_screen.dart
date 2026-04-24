import 'package:flutter/material.dart';

import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/mode_selector.dart';
import '../utils/constants.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  void _open(BuildContext ctx, Widget page) {
    Navigator.push(ctx, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => _open(context, const HistoryScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _open(context, const SettingsScreen()),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24), // đúng spec
        child: const Column(
          children: [
            ModeSelector(),
            SizedBox(height: 12),
            DisplayArea(),
            SizedBox(height: 12),
            Expanded(child: ButtonGrid()),
          ],
        ),
      ),
    );
  }
}