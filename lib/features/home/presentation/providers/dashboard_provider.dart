import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/usecases/get_daily_summary.dart';
import '../../application/usecases/get_meals_for_date.dart';
import '../../application/usecases/create_meal.dart';
import '../../domain/entities/daily_summary.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../infrastructure/repositories/dashboard_repository_impl.dart';
import '../../../../shared/analytics/analytics_service.dart';
import '../../../../shared/supabase/supabase_service.dart';

// Repository Provider
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(
    supabaseService: SupabaseService.instance,
  );
});

// Use Case Providers
final getDailySummaryProvider = Provider<GetDailySummary>((ref) {
  return GetDailySummary(ref.watch(dashboardRepositoryProvider));
});

final getMealsForDateProvider = Provider<GetMealsForDate>((ref) {
  return GetMealsForDate(ref.watch(dashboardRepositoryProvider));
});

final createMealProvider = Provider<CreateMeal>((ref) {
  return CreateMeal(ref.watch(dashboardRepositoryProvider));
});

// Dashboard State
enum DashboardStatus {
  initial,
  loading,
  loaded,
  error,
}

class DashboardState {
  final DashboardStatus status;
  final DailySummary? dailySummary;
  final List<Meal> meals;
  final String? errorMessage;

  const DashboardState({
    this.status = DashboardStatus.initial,
    this.dailySummary,
    this.meals = const [],
    this.errorMessage,
  });

  DashboardState copyWith({
    DashboardStatus? status,
    DailySummary? dailySummary,
    List<Meal>? meals,
    String? errorMessage,
  }) {
    return DashboardState(
      status: status ?? this.status,
      dailySummary: dailySummary ?? this.dailySummary,
      meals: meals ?? this.meals,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isLoading => status == DashboardStatus.loading;
  bool get hasError => status == DashboardStatus.error;
  bool get isLoaded => status == DashboardStatus.loaded;
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  final GetDailySummary _getDailySummary;
  final GetMealsForDate _getMealsForDate;
  final CreateMeal _createMeal;

  DashboardNotifier({
    required GetDailySummary getDailySummary,
    required GetMealsForDate getMealsForDate,
    required CreateMeal createMeal,
  })  : _getDailySummary = getDailySummary,
        _getMealsForDate = getMealsForDate,
        _createMeal = createMeal,
        super(const DashboardState());

  Future<void> loadDashboard(DateTime date) async {
    state = state.copyWith(status: DashboardStatus.loading);

    // Load daily summary
    final summaryResult = await _getDailySummary(date);
    
    summaryResult.fold(
      (failure) => state = state.copyWith(
        status: DashboardStatus.error,
        errorMessage: failure.message,
      ),
      (summary) {
        state = state.copyWith(
          dailySummary: summary,
        );
      },
    );

    // Load meals
    final mealsResult = await _getMealsForDate(date);
    
    mealsResult.fold(
      (failure) => state = state.copyWith(
        status: DashboardStatus.error,
        errorMessage: failure.message,
      ),
      (meals) {
        state = state.copyWith(
          meals: meals,
          status: DashboardStatus.loaded,
        );
      },
    );
  }

  Future<void> addMeal(Meal meal) async {
    state = state.copyWith(status: DashboardStatus.loading);

    final result = await _createMeal(meal);

    result.fold(
      (failure) => state = state.copyWith(
        status: DashboardStatus.error,
        errorMessage: failure.message,
      ),
      (createdMeal) async {
        final updatedMeals = [createdMeal, ...state.meals];
        state = state.copyWith(
          meals: updatedMeals,
          status: DashboardStatus.loaded,
        );
        await AnalyticsService.instance.capture(
          'meal_created',
          properties: {
            'meal_type': createdMeal.mealType.name,
            'has_photo': createdMeal.imageUrl != null,
            'calorie_range': _calorieRange(createdMeal.calories),
          },
        );
      },
    );
  }

  String _calorieRange(int calories) {
    if (calories < 300) return 'under_300';
    if (calories < 600) return '300_to_599';
    if (calories < 900) return '600_to_899';
    return '900_or_more';
  }

  void clearError() {
    state = state.copyWith(
      status: state.isLoaded ? DashboardStatus.loaded : DashboardStatus.initial,
      errorMessage: null,
    );
  }
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  return DashboardNotifier(
    getDailySummary: ref.watch(getDailySummaryProvider),
    getMealsForDate: ref.watch(getMealsForDateProvider),
    createMeal: ref.watch(createMealProvider),
  );
});
