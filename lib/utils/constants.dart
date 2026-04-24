class CalculationHistory {
  final String expression;
  final String result;
  final DateTime timestamp;

  const CalculationHistory({
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'expression': expression,
        'result': result,
        'timestamp': timestamp.toIso8601String(),
      };

  factory CalculationHistory.fromMap(Map<String, dynamic> m) {
    return CalculationHistory(
      expression: m['expression'] ?? '',
      result: m['result'] ?? '',
      timestamp: DateTime.tryParse(m['timestamp'] ?? '') ?? DateTime.now(),
    );
  }
}