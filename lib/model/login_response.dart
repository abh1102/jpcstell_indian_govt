class LoginResponse {
  final String message;
  final bool success;
  final String? token;
  final int? userId;
  final Map<String, dynamic>? user;

  LoginResponse({
    required this.message,
    required this.success,
    this.token,
    this.userId,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final success = json['success'] is bool
        ? json['success'] as bool
        : json['status'] == 'success' || json['token'] != null;

    final message = json['message'] as String? ??
        json['detail'] as String? ??
        (success ? 'Login successful' : 'Login failed');

    // API returns user data under 'data' key (not 'user')
    final dynamic userData = json['data'] ?? json['user'];
    Map<String, dynamic>? userMap;
    if (userData is Map<String, dynamic>) {
      userMap = userData;
    }

    // Extract user_id: try 'id' or 'user_id' inside the data map
    int? extractedUserId;
    if (userMap != null) {
      extractedUserId = _extractInt(userMap, 'id') ?? _extractInt(userMap, 'user_id');
    }
    // Fallback: top-level 'user_id'
    extractedUserId ??= _extractInt(json, 'user_id');

    return LoginResponse(
      message: message,
      success: success,
      token: json['token'] as String?,
      userId: extractedUserId,
      user: userMap,
    );
  }

  static int? _extractInt(Map<String, dynamic> map, String key) {
    final value = map[key];
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
