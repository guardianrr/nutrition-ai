import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'shared/supabase/supabase_service.dart';
import 'shared/revenuecat/revenuecat_service.dart';
import 'shared/firebase/firebase_service.dart';
import 'shared/analytics/analytics_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize configuration
  final env = const String.fromEnvironment('ENV', defaultValue: 'dev');
  await AppConfig.init(env: env);

  // Initialize services
  await SupabaseService.initialize();
  
  // RevenueCat doesn't work on web
  if (!kIsWeb) {
    try {
      await RevenueCatService.initialize();
    } catch (e) {
      // RevenueCat initialization failed - continue without it
      if (kDebugMode) print('RevenueCat initialization failed: $e');
    }
  }
  
  // Firebase doesn't work well on web without proper config
  if (!kIsWeb) {
    try {
      await FirebaseService.initialize();
    } catch (e) {
      if (kDebugMode) print('Firebase initialization failed: $e');
    }
  }
  
  try {
    await AnalyticsService.initialize();
  } catch (e) {
    if (kDebugMode) print('Analytics initialization failed: $e');
  }

  runApp(
    const ProviderScope(
      child: NutritionApp(),
    ),
  );
}

class NutritionApp extends ConsumerWidget {
  const NutritionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: AppConfig.instance.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}
