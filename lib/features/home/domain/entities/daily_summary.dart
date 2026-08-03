class DailySummary {
  final String id;
  final String userId;
  final DateTime date;
  final int totalCalories;
  final int proteinGrams;
  final int carbsGrams;
  final int fatGrams;
  final int fiberGrams;
  final int sugarGrams;
  final int sodiumMg;
  final int mealCount;
  final int waterIntakeMl;
  final List<String> mealIds;

  const DailySummary({
    required this.id,
    required this.userId,
    required this.date,
    required this.totalCalories,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.fiberGrams,
    required this.sugarGrams,
    required this.sodiumMg,
    required this.mealCount,
    this.waterIntakeMl = 0,
    this.mealIds = const [],
  });

  // Calculated properties
  double get proteinCalories => proteinGrams * 4.0;
  double get carbsCalories => carbsGrams * 4.0;
  double get fatCalories => fatGrams * 9.0;

  double get proteinPercentage => totalCalories > 0 ? (proteinCalories / totalCalories * 100) : 0;
  double get carbsPercentage => totalCalories > 0 ? (carbsCalories / totalCalories * 100) : 0;
  double get fatPercentage => totalCalories > 0 ? (fatCalories / totalCalories * 100) : 0;
}
