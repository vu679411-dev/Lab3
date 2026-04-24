class CalculatorSettings {
  final int precision;
  final bool haptic;
  final bool sound;
  final int historyLimit;

  const CalculatorSettings({
    this.precision = 6,
    this.haptic = true,
    this.sound = false,
    this.historyLimit = 50,
  });

  Map<String, dynamic> toJson() => {
        'precision': precision,
        'haptic': haptic,
        'sound': sound,
        'historyLimit': historyLimit,
      };

  factory CalculatorSettings.fromJson(Map<String, dynamic> json) {
    return CalculatorSettings(
      precision: (json['precision'] ?? 6).clamp(2, 10),
      haptic: json['haptic'] ?? true,
      sound: json['sound'] ?? false,
      historyLimit: json['historyLimit'] ?? 50,
    );
  }
}