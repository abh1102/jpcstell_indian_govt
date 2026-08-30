class NotificationModel {
  final int id;
  final String title;
  final String message;
  final String? pdf;
  final bool isRead;
  final String createdAt;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    this.pdf,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      pdf: json['pdf'],
      isRead: json['is_read'] ?? false,
      createdAt: json['created_at'] ?? '',
    );
  }

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      title: title,
      message: message,
      pdf: pdf,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
    );
  }

  /// Returns a formatted date string from the ISO 8601 created_at value.
  String get formattedDate {
    try {
      final dateTime = DateTime.parse(createdAt);
      final day = dateTime.day.toString().padLeft(2, '0');
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      final month = months[dateTime.month - 1];
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$day $month ${dateTime.year} - $hour:$minute';
    } catch (_) {
      return createdAt;
    }
  }
}
