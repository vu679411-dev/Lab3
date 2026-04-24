import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalculatorButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  State<CalculatorButton> createState() => _State();
}

class _State extends State<CalculatorButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController ctrl =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 150));

  double get scale => 1 - ctrl.value * 0.1;

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  void _tap() {
    HapticFeedback.lightImpact(); // ✅ thêm rung nhẹ
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => ctrl.forward(),
      onTapUp: (_) {
        ctrl.reverse();
        _tap();
      },
      onTapCancel: () => ctrl.reverse(),
      child: AnimatedBuilder(
        animation: ctrl,
        builder: (_, __) {
          return Transform.scale(
            scale: scale,
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}