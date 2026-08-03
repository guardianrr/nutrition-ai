import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrition_app/features/meal_capture/presentation/pages/meal_capture_page.dart';

void main() {
  group('MealCapturePage Widget Tests', () {
    testWidgets('should render meal capture page', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MealCapturePage(),
          ),
        ),
      );

      expect(find.text('Add Meal'), findsOneWidget);
      expect(find.text('Meal Type'), findsOneWidget);
      expect(find.text('Meal Photo (Optional)'), findsOneWidget);
      expect(find.text('Meal Name'), findsOneWidget);
      expect(find.text('Calories'), findsOneWidget);
      expect(find.text('Macronutrients'), findsOneWidget);
    });

    testWidgets('should render meal type selector', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MealCapturePage(),
          ),
        ),
      );

      expect(find.text('Breakfast'), findsOneWidget);
      expect(find.text('Lunch'), findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text('Snack'), findsOneWidget);
    });

    testWidgets('should render image picker buttons', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MealCapturePage(),
          ),
        ),
      );

      expect(find.text('Camera'), findsOneWidget);
      expect(find.text('Gallery'), findsOneWidget);
    });

    testWidgets('should render macronutrient fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MealCapturePage(),
          ),
        ),
      );

      expect(find.text('Protein (g)'), findsOneWidget);
      expect(find.text('Carbs (g)'), findsOneWidget);
      expect(find.text('Fat (g)'), findsOneWidget);
      expect(find.text('Fiber (g)'), findsOneWidget);
      expect(find.text('Sugar (g)'), findsOneWidget);
      expect(find.text('Sodium (mg)'), findsOneWidget);
    });

    testWidgets('should validate required fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: MealCapturePage(),
          ),
        ),
      );

      // Tap add meal button without filling fields
      await tester.tap(find.text('Add Meal'));
      await tester.pump();

      // Should show validation errors
      expect(find.text('Meal name is required'), findsOneWidget);
      expect(find.text('Calories are required'), findsOneWidget);
    });
  });
}
