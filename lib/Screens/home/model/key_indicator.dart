// ============================================================
// INDICATOR MODEL
// ============================================================

class KeyIndicator {
  final String title;
  final String value;
  final String unit;
  final String change;
  final bool isPositive;

  KeyIndicator({
    required this.title,
    required this.value,
    required this.unit,
    required this.change,
    required this.isPositive,
  });
}
