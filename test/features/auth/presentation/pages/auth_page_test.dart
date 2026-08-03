import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrition_app/features/auth/presentation/pages/auth_page.dart';

void main() {
  group('AuthPage Widget Tests', () {
    testWidgets('should display app title and icon', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: AuthPage(),
          ),
        ),
      );

      expect(find.text('Nutrition App'), findsOneWidget);
      expect(find.byIcon(Icons.restaurant_menu), findsOneWidget);
    });

    testWidgets('should display sign in text initially', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: AuthPage(),
          ),
        ),
      );

      expect(find.text('Sign in to continue'), findsOneWidget);
    });

    testWidgets('should toggle between sign in and sign up', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: AuthPage(),
          ),
        ),
      );

      expect(find.text("Don't have an account? "), findsOneWidget);
      expect(find.text('Sign Up'), findsOneWidget);

      await tester.tap(find.text('Sign Up'));
      await tester.pump();

      expect(find.text('Already have an account? '), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('should display email form', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: AuthPage(),
          ),
        ),
      );

      expect(find.byType(TextFormField), findsWidgets);
    });

    testWidgets('should display social auth buttons', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: AuthPage(),
          ),
        ),
      );

      expect(find.text('Or continue with'), findsOneWidget);
    });
  });
}
