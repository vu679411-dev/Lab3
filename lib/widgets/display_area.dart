import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CalculatorProvider>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (c.hasMemory)
            const Text("M", style: TextStyle(fontWeight: FontWeight.bold)),

          Text(c.last),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              c.expr,
              style: const TextStyle(fontSize: 20),
            ),
          ),

          Text(
            c.display,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: c.error
                  ? Colors.red
                  : Theme.of(context).colorScheme.tertiary,
            ),
          ),
        ],
      ),
    );
  }
}