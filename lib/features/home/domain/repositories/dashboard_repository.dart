import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/daily_summary.dart';
import '../entities/meal.dart';

abstract class DashboardRepository {
  // Daily Summary
  Future<Either<Failure, DailySummary>> getDailySummary(DateTime date);
  Future<Either<Failure, DailySummary>> createDailySummary(DateTime date);
  Future<Either<Failure, DailySummary>> updateDailySummary(DailySummary summary);

  // Meals
  Future<Either<Failure, List<Meal>>> getMealsForDate(DateTime date);
  Future<Either<Failure, Meal>> getMealById(String id);
  Future<Either<Failure, Meal>> createMeal(Meal meal);
  Future<Either<Failure, Meal>> updateMeal(Meal meal);
  Future<Either<Failure, void>> deleteMeal(String id);

  // Quick Stats
  Future<Either<Failure, int>> getTotalCaloriesForDate(DateTime date);
  Future<Either<Failure, int>> getMealCountForDate(DateTime date);
}
