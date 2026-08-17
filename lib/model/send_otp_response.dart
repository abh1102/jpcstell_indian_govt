class SendOtpResponse {
  final String message;
  final int otp;

  SendOtpResponse({
    required this.message,
    required this.otp,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      message: json['message'] as String? ?? '',
      otp: json['otp'] is int
          ? json['otp'] as int
          : int.tryParse('${json['otp']}') ?? 0,
    );
  }
}
