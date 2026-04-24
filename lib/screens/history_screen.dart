import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  String _time(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final items = calc.history;

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: items.isEmpty
            ? []
            : [
                IconButton(
                  icon: const Icon(Icons.delete_sweep),
                  onPressed: () => _showClear(context, calc),
                )
              ],
      ),
      body: items.isEmpty
          ? const Center(
              child: Icon(Icons.history, size: 70, color: Colors.grey),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final item = items[i];

                return ListTile(
                  title: Text(item.expr),
                  subtitle: Text('= ${item.value}'),
                  trailing: Text(_time(item.time)),
                  onTap: () {
                    calc.setExpression(item.expr); // FIX
                    Navigator.pop(context);
                  },
                );
              },
            ),
    );
  }

  void _showClear(BuildContext context, CalculatorProvider calc) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear history?'),
        content: const Text('This cannot be undone'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              calc.history.clear();
              Navigator.pop(context);
              calc.notifyListeners();
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}