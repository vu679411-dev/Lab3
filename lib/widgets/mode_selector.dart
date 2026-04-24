import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/calculator_mode.dart';
import '../providers/calculator_provider.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CalculatorProvider>();

    return SegmentedButton<CalculatorMode>(
      segments: CalculatorMode.values
          .map((m) => ButtonSegment(
                value: m,
                label: Text(m.label),
              ))
          .toList(),
      selected: {c.mode},
      onSelectionChanged: (v) => c.setMode(v.first),
    );
  }
}