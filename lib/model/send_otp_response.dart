class SendOtpResponse {
  final String message;
  final int otp;
  final int? userId;

  SendOtpResponse({
    required this.message,
    required this.otp,
    this.userId,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      message: json['message'] as String? ?? '',
      otp: json['otp'] is int
          ? json['otp'] as int
          : int.tryParse('${json['otp']}') ?? 0,
      userId: json['user_id'] is int
          ? json['user_id'] as int
          : int.tryParse('${json['user_id']}'),
    );
  }
}
