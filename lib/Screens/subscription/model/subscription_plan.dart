class SubscriptionPlan {
  final int id;
  final String title;
  final String subtitle;
  final String price;
  final String baseAmount;
  final String variableAmount;
  final String planType;
  final String? report;
  final String paymentMode;
  final String features;
  final int duration;
  final String financialYear;
  final String? month;
  final bool isArchived;
  final bool isActive;
  final String createdAt;
  final List<int> roles;

  SubscriptionPlan({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.baseAmount,
    required this.variableAmount,
    required this.planType,
    this.report,
    required this.paymentMode,
    required this.features,
    required this.duration,
    required this.financialYear,
    this.month,
    required this.isArchived,
    required this.isActive,
    required this.createdAt,
    required this.roles,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      id: json['id'] as int? ?? 0,
      title: (json['title'] ?? '') as String,
      subtitle: (json['subtitle'] ?? '') as String,
      price: (json['price'] ?? '0') as String,
      baseAmount: (json['base_amount'] ?? '0') as String,
      variableAmount: (json['variable_amount'] ?? '0') as String,
      planType: (json['plan_type'] ?? '') as String,
      report: json['report'] as String?,
      paymentMode: (json['payment_mode'] ?? '') as String,
      features: (json['features'] ?? '') as String,
      duration: json['duration'] as int? ?? 0,
      financialYear: (json['financial_year'] ?? '') as String,
      month: json['month'] as String?,
      isArchived: json['is_archived'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? false,
      createdAt: (json['created_at'] ?? '') as String,
      roles: (json['roles'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
    );
  }

  /// Returns features as a list, splitting on newlines and filtering empties.
  List<String> get featuresList {
    return features
        .split(RegExp(r'[\r\n]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  /// Formatted price with currency symbol.
  String get formattedPrice {
    final numPrice = double.tryParse(price) ?? 0;
    if (numPrice == 0) return 'Free';
    return '₹ ${_formatNumber(numPrice)}';
  }

  String _formatNumber(double number) {
    final intPart = number.toInt();
    return '$intPart/-';
  }
}
