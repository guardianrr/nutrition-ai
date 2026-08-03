import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/meal_capture/presentation/pages/meal_capture_page.dart';
import '../../features/meal_analysis/presentation/pages/meal_analysis_page.dart';
import '../../features/meal_history/presentation/pages/meal_history_page.dart';
import '../../features/daily_summary/presentation/pages/daily_summary_page.dart';
import '../../features/premium/presentation/pages/premium_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeAuth,
    routes: [
      GoRoute(
        path: AppConstants.routeAuth,
        name: 'auth',
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: AppConstants.routeOnboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppConstants.routeHome,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppConstants.routeMealCapture,
        name: 'meal-capture',
        builder: (context, state) => const MealCapturePage(),
      ),
      GoRoute(
        path: AppConstants.routeMealAnalysis,
        name: 'meal-analysis',
        builder: (context, state) => const MealAnalysisPage(),
      ),
      GoRoute(
        path: AppConstants.routeMealHistory,
        name: 'meal-history',
        builder: (context, state) => const MealHistoryPage(),
      ),
      GoRoute(
        path: AppConstants.routeDailySummary,
        name: 'daily-summary',
        builder: (context, state) => const DailySummaryPage(),
      ),
      GoRoute(
        path: AppConstants.routePremium,
        name: 'premium',
        builder: (context, state) => const PremiumPage(),
      ),
      GoRoute(
        path: AppConstants.routeSettings,
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}
