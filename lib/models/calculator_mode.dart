enum CalculatorMode { basic, scientific, programmer }

extension CalculatorModeX on CalculatorMode {
  String get label => switch (this) {
        CalculatorMode.basic => "Basic",
        CalculatorMode.scientific => "Scientific",
        CalculatorMode.programmer => "Programmer",
      };
}

enum AngleMode { deg, rad }

enum NumberBase { bin, oct, dec, hex }

extension NumberBaseX on NumberBase {
  int get radix => switch (this) {
        NumberBase.bin => 2,
        NumberBase.oct => 8,
        NumberBase.dec => 10,
        NumberBase.hex => 16,
      };

  String format(int value) {
    return value.toRadixString(radix).toUpperCase();
  }
}