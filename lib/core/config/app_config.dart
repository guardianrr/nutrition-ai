import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static late AppConfig _instance;
  
  late final String environment;
  late final String appName;
  late final String appVersion;
  late final String supabaseUrl;
  late final String supabaseAnonKey;
  late final String revenueCatApiKey;
  late final String firebaseApiKey;
  late final String firebaseAppId;
  late final String firebaseMessagingSenderId;
  late final String firebaseProjectId;
  late final String posthogApiKey;
  late final String posthogHost;
  late final String apiBaseUrl;
  late final int apiTimeout;
  late final bool enableAnalytics;
  late final bool enableCrashlytics;
  late final bool enablePushNotifications;

  AppConfig._();

  static Future<AppConfig> init({String env = 'dev'}) async {
    _instance = AppConfig._();
    
    await dotenv.load(fileName: '.env.$env');
    
    _instance.environment = dotenv.env['ENV'] ?? 'dev';
    _instance.appName = dotenv.env['APP_NAME'] ?? 'Nutrition App';
    _instance.appVersion = dotenv.env['APP_VERSION'] ?? '1.0.0';
    _instance.supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
    _instance.supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';
    _instance.revenueCatApiKey = dotenv.env['REVENUECAT_API_KEY'] ?? '';
    _instance.firebaseApiKey = dotenv.env['FIREBASE_API_KEY'] ?? '';
    _instance.firebaseAppId = dotenv.env['FIREBASE_APP_ID'] ?? '';
    _instance.firebaseMessagingSenderId = dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? '';
    _instance.firebaseProjectId = dotenv.env['FIREBASE_PROJECT_ID'] ?? '';
    _instance.posthogApiKey = dotenv.env['POSTHOG_API_KEY'] ?? '';
    _instance.posthogHost = dotenv.env['POSTHOG_HOST'] ?? 'https://app.posthog.com';
    _instance.apiBaseUrl = dotenv.env['API_BASE_URL'] ?? '';
    _instance.apiTimeout = int.tryParse(dotenv.env['API_TIMEOUT'] ?? '30000') ?? 30000;
    _instance.enableAnalytics = dotenv.env['ENABLE_ANALYTICS']?.toLowerCase() == 'true';
    _instance.enableCrashlytics = dotenv.env['ENABLE_CRASHLYTICS']?.toLowerCase() == 'true';
    _instance.enablePushNotifications = dotenv.env['ENABLE_PUSH_NOTIFICATIONS']?.toLowerCase() == 'true';
    
    return _instance;
  }

  static AppConfig get instance => _instance;
  
  bool get isDev => environment == 'dev';
  bool get isProd => environment == 'prod';
}
