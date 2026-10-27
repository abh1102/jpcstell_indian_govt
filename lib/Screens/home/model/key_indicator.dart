// ============================================================
// INDICATOR MODEL
// ============================================================

class KeyIndicator {
  final String dataType;
  final String title;
  final String subTitle;
  final String icon;
  final double value;

  KeyIndicator({
    required this.dataType,
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.value,
  });

  factory KeyIndicator.fromJson(Map<String, dynamic> json) {
    return KeyIndicator(
      dataType: json['data_type']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subTitle: json['sub_title']?.toString() ?? '',
      icon: json['icon']?.toString() ?? '',
      value: (json['value'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get displayValue {
    if (value == value.roundToDouble() && value < 1000) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(2);
  }

  String get iconUrl {
    if (icon.isEmpty) return '';
    if (icon.startsWith('http')) return icon;
    if (icon.startsWith('/')) {
      return 'https://jpcsteel.co.in$icon';
    }
    return 'https://jpcsteel.co.in/$icon';
  }
}
