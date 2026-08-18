class LoginResponse {
  final String message;
  final bool success;
  final String? token;
  final Map<String, dynamic>? user;

  LoginResponse({
    required this.message,
    required this.success,
    this.token,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final success = json['success'] is bool
        ? json['success'] as bool
        : json['status'] == 'success' || json['token'] != null;

    final message = json['message'] as String? ??
        json['detail'] as String? ??
        (success ? 'Login successful' : 'Login failed');

    return LoginResponse(
      message: message,
      success: success,
      token: json['token'] as String?,
      user: json['user'] is Map<String, dynamic>
          ? json['user'] as Map<String, dynamic>
          : null,
    );
  }
}
