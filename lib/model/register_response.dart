class RegisterResponse {
  final String message;
  final bool success;

  RegisterResponse({
    required this.message,
    required this.success,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    // Treat the presence of a created object (e.g. id / user) as success,
    // since the backend may not return an explicit success flag.
    final hasRecord =
        json['id'] != null || json['user'] != null || json['pk'] != null;

    final success = json['success'] is bool
        ? json['success'] as bool
        : hasRecord || json['status'] == 'success';

    final message = json['message'] as String? ??
        json['detail'] as String? ??
        (success ? 'Account created successfully' : 'Registration failed');

    return RegisterResponse(
      message: message,
      success: success,
    );
  }
}
