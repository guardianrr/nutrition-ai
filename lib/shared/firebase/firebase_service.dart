import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/app_config.dart';

class FirebaseService {
  static FirebaseService? _instance;
  
  FirebaseService._internal();

  static FirebaseService get instance {
    _instance ??= FirebaseService._internal();
    return _instance!;
  }

  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: AppConfig.instance.firebaseApiKey,
        appId: AppConfig.instance.firebaseAppId,
        messagingSenderId: AppConfig.instance.firebaseMessagingSenderId,
        projectId: AppConfig.instance.firebaseProjectId,
      ),
    );

    if (AppConfig.instance.enableCrashlytics) {
      FlutterError.onError = (errorDetails) {
        FirebaseCrashlytics.instance.recordError(
          errorDetails.exception,
          errorDetails.stack,
          fatal: true,
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
    }

    if (AppConfig.instance.enablePushNotifications) {
      await _setupMessaging();
    }
  }

  static Future<void> _setupMessaging() async {
    final messaging = FirebaseMessaging.instance;
    
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (kDebugMode) {
      print('Notification permission granted: ${settings.authorizationStatus}');
    }

    final token = await messaging.getToken();
    if (kDebugMode && token != null) {
      print('FCM Token: $token');
    }
  }

  static Future<String?> getFCMToken() async {
    return await FirebaseMessaging.instance.getToken();
  }
}
