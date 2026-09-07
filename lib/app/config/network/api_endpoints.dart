class ApiEndpoints {

  static const String sendOtp = 'api/auth/send-otp';
  static const String register = 'api/auth/register/';
  static const String login = 'api/auth/login/';

  // Home APIs
  static const String keyIndicators = 'api/key-indicators/';
  static const String latestNews = 'api/latest-news/';

  // Reports API
  static const String allReports = 'api/all-reports/';

  // Support Tickets API
  static const String createTicket = 'api/support/tickets/';
  static String getTickets(int userId) => 'api/support/tickets/$userId/';

  // Auth APIs
  static const String forgotPassword = 'api/auth/forgot-password/';

  // Change Password API
  static const String changePassword = 'api/auth/change-password/';

  // Profile API
  static String getProfile(int userId) => 'api/profile/$userId/';
  static const String updateProfile = 'api/profile/';

  // Notifications API
  static const String notifications = 'api/notifications/';

  // Subscription Plans API
  static const String subscriptionPlans = 'api/subscription-plans/';
}
