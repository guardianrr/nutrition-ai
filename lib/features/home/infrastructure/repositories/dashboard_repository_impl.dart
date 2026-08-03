import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failures.dart';
import '../../../../shared/supabase/supabase_service.dart';
import '../../domain/entities/daily_summary.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final SupabaseService _supabaseService;

  DashboardRepositoryImpl({required SupabaseService supabaseService})
      : _supabaseService = supabaseService;

  @override
  Future<Either<Failure, DailySummary>> getDailySummary(DateTime date) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final dateString = _formatDate(date);
      
      final response = await _supabaseService.client
          .from('daily_summaries')
          .select()
          .eq('user_id', userId)
          .eq('date', dateString)
          .maybeSingle();

      if (response == null) {
        return const Left(ValidationFailure('Daily summary not found'));
      }

      return Right(_mapToDailySummary(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DailySummary>> createDailySummary(DateTime date) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final dateString = _formatDate(date);
      
      final newSummary = {
        'user_id': userId,
        'date': dateString,
        'total_calories': 0,
        'protein_grams': 0,
        'carbs_grams': 0,
        'fat_grams': 0,
        'fiber_grams': 0,
        'sugar_grams': 0,
        'sodium_mg': 0,
        'meal_count': 0,
        'water_intake_ml': 0,
        'meal_ids': [],
      };

      final response = await _supabaseService.client
          .from('daily_summaries')
          .insert(newSummary)
          .select()
          .single();

      return Right(_mapToDailySummary(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DailySummary>> updateDailySummary(DailySummary summary) async {
    try {
      final response = await _supabaseService.client
          .from('daily_summaries')
          .update({
            'total_calories': summary.totalCalories,
            'protein_grams': summary.proteinGrams,
            'carbs_grams': summary.carbsGrams,
            'fat_grams': summary.fatGrams,
            'fiber_grams': summary.fiberGrams,
            'sugar_grams': summary.sugarGrams,
            'sodium_mg': summary.sodiumMg,
            'meal_count': summary.mealCount,
            'water_intake_ml': summary.waterIntakeMl,
            'meal_ids': summary.mealIds,
          })
          .eq('id', summary.id)
          .select()
          .single();

      return Right(_mapToDailySummary(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Meal>>> getMealsForDate(DateTime date) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final dateString = _formatDate(date);
      
      final response = await _supabaseService.client
          .from('meals')
          .select()
          .eq('user_id', userId)
          .eq('date', dateString)
          .order('created_at', ascending: false);

      final meals = response.map((data) => _mapToMeal(data)).toList();
      return Right(meals);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Meal>> getMealById(String id) async {
    try {
      final response = await _supabaseService.client
          .from('meals')
          .select()
          .eq('id', id)
          .single();

      return Right(_mapToMeal(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Meal>> createMeal(Meal meal) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final mealData = {
        'user_id': userId,
        'date': _formatDate(meal.date),
        'meal_type': meal.mealType.name,
        'name': meal.name,
        'calories': meal.calories,
        'protein_grams': meal.proteinGrams,
        'carbs_grams': meal.carbsGrams,
        'fat_grams': meal.fatGrams,
        'fiber_grams': meal.fiberGrams,
        'sugar_grams': meal.sugarGrams,
        'sodium_mg': meal.sodiumMg,
        'image_url': meal.imageUrl,
        'notes': meal.notes,
      };

      final response = await _supabaseService.client
          .from('meals')
          .insert(mealData)
          .select()
          .single();

      return Right(_mapToMeal(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Meal>> updateMeal(Meal meal) async {
    try {
      final response = await _supabaseService.client
          .from('meals')
          .update({
            'meal_type': meal.mealType.name,
            'name': meal.name,
            'calories': meal.calories,
            'protein_grams': meal.proteinGrams,
            'carbs_grams': meal.carbsGrams,
            'fat_grams': meal.fatGrams,
            'fiber_grams': meal.fiberGrams,
            'sugar_grams': meal.sugarGrams,
            'sodium_mg': meal.sodiumMg,
            'image_url': meal.imageUrl,
            'notes': meal.notes,
          })
          .eq('id', meal.id)
          .select()
          .single();

      return Right(_mapToMeal(response));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMeal(String id) async {
    try {
      await _supabaseService.client.from('meals').delete().eq('id', id);
      return const Right(null);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getTotalCaloriesForDate(DateTime date) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final dateString = _formatDate(date);
      
      final response = await _supabaseService.client
          .from('meals')
          .select('calories')
          .eq('user_id', userId)
          .eq('date', dateString);

      final totalCalories = response.fold<int>(
        0,
        (sum, meal) => sum + (meal['calories'] as int? ?? 0),
      );

      return Right(totalCalories);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getMealCountForDate(DateTime date) async {
    try {
      final userId = _supabaseService.auth.currentUser?.id;
      if (userId == null) {
        return const Left(AuthenticationFailure('User not authenticated'));
      }

      final dateString = _formatDate(date);
      
      final response = await _supabaseService.client
          .from('meals')
          .select('id')
          .eq('user_id', userId)
          .eq('date', dateString);

      return Right(response.length);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  DailySummary _mapToDailySummary(Map<String, dynamic> data) {
    return DailySummary(
      id: data['id'] as String,
      userId: data['user_id'] as String,
      date: DateTime.parse(data['date'] as String),
      totalCalories: data['total_calories'] as int? ?? 0,
      proteinGrams: data['protein_grams'] as int? ?? 0,
      carbsGrams: data['carbs_grams'] as int? ?? 0,
      fatGrams: data['fat_grams'] as int? ?? 0,
      fiberGrams: data['fiber_grams'] as int? ?? 0,
      sugarGrams: data['sugar_grams'] as int? ?? 0,
      sodiumMg: data['sodium_mg'] as int? ?? 0,
      mealCount: data['meal_count'] as int? ?? 0,
      waterIntakeMl: data['water_intake_ml'] as int? ?? 0,
      mealIds: (data['meal_ids'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Meal _mapToMeal(Map<String, dynamic> data) {
    return Meal(
      id: data['id'] as String,
      userId: data['user_id'] as String,
      date: DateTime.parse(data['date'] as String),
      mealType: MealType.values.firstWhere(
        (e) => e.name == data['meal_type'],
        orElse: () => MealType.snack,
      ),
      name: data['name'] as String,
      calories: data['calories'] as int? ?? 0,
      proteinGrams: data['protein_grams'] as int? ?? 0,
      carbsGrams: data['carbs_grams'] as int? ?? 0,
      fatGrams: data['fat_grams'] as int? ?? 0,
      fiberGrams: data['fiber_grams'] as int? ?? 0,
      sugarGrams: data['sugar_grams'] as int? ?? 0,
      sodiumMg: data['sodium_mg'] as int? ?? 0,
      imageUrl: data['image_url'] as String?,
      notes: data['notes'] as String?,
      createdAt: data['created_at'] != null 
          ? DateTime.parse(data['created_at'] as String) 
          : null,
      updatedAt: data['updated_at'] != null 
          ? DateTime.parse(data['updated_at'] as String) 
          : null,
    );
  }
}
