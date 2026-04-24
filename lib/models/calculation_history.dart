class CalculationHistory {
  final String expr;
  final String value;
  final DateTime time;

  const CalculationHistory({
    required this.expr,
    required this.value,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
        'expr': expr,
        'value': value,
        'time': time.toIso8601String(),
      };

  factory CalculationHistory.fromMap(Map<String, dynamic> m) {
    return CalculationHistory(
      // 🔥 hỗ trợ cả key cũ và mới
      expr: m['expr'] ?? m['expression'] ?? '',
      value: m['value'] ?? m['result'] ?? '',
      time: DateTime.tryParse(
            m['time'] ?? m['timestamp'] ?? '',
          ) ??
          DateTime.now(),
    );
  }
}