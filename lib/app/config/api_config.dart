class ApiConfig {
  // false = Staging
  // true  = Production
  static bool useProduction = false;

  static const String stagingUrl =
      'https://staging.jpcsteel.com/';

  static const String productionUrl =
      'https://your-production-api.com';


  static String get baseUrl {
    return useProduction ? productionUrl : stagingUrl;
  }

  /// Subscription (plans) page shown in the in-app webview.
  static String get subscriptionUrl {
    return '${baseUrl}subscription/';
  }
}
