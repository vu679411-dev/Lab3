import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';
import '../providers/theme_provider.dart';
import '../models/calculator_mode.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final calc = context.watch<CalculatorProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _Section('Theme'),

          ListTile(
            title: const Text('Theme Mode'),
            trailing: DropdownButton<ThemeMode>(
              value: theme.mode,
              items: const [
                DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
              ],
              onChanged: (v) {
                if (v != null) theme.setMode(v);
              },
            ),
          ),

          const _Section('Scientific'),

          ListTile(
            title: const Text('Angle Mode'),
            trailing: SegmentedButton<AngleMode>(
              segments: const [
                ButtonSegment(value: AngleMode.deg, label: Text('DEG')),
                ButtonSegment(value: AngleMode.rad, label: Text('RAD')),
              ],
              selected: {calc.angle},
              onSelectionChanged: (_) => calc.toggleAngle(),
            ),
          ),

          const _Section('Display'),

          ListTile(
            title: const Text('Precision'),
            trailing: DropdownButton<int>(
              value: calc.precision,
              items: List.generate(
                9,
                (i) => DropdownMenuItem(
                  value: i + 2,
                  child: Text('${i + 2}'),
                ),
              ),
              onChanged: (v) {
                // bạn có thể thêm save nếu cần
              },
            ),
          ),

          const _Section('History'),

          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text(
              'Clear history',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              calc.history.clear();
              calc.notifyListeners();
            },
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String text;
  const _Section(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
}