class AppConstants {
  // App
  static const String appName = 'Nutrition App';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyOnboardingCompleted = 'onboarding_completed';
  
  // Route Paths
  static const String routeAuth = '/auth';
  static const String routeOnboarding = '/onboarding';
  static const String routeHome = '/home';
  static const String routeMealCapture = '/meal-capture';
  static const String routeMealAnalysis = '/meal-analysis';
  static const String routeMealHistory = '/meal-history';
  static const String routeDailySummary = '/daily-summary';
  static const String routePremium = '/premium';
  static const String routeSettings = '/settings';
  
  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);
}
