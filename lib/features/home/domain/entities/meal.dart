enum MealType {
  breakfast,
  lunch,
  dinner,
  snack,
}

class Meal {
  final String id;
  final String userId;
  final DateTime date;
  final MealType mealType;
  final String name;
  final int calories;
  final int proteinGrams;
  final int carbsGrams;
  final int fatGrams;
  final int fiberGrams;
  final int sugarGrams;
  final int sodiumMg;
  final String? imageUrl;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Meal({
    required this.id,
    required this.userId,
    required this.date,
    required this.mealType,
    required this.name,
    required this.calories,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.fiberGrams,
    required this.sugarGrams,
    required this.sodiumMg,
    this.imageUrl,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  // Calculated properties
  double get proteinCalories => proteinGrams * 4.0;
  double get carbsCalories => carbsGrams * 4.0;
  double get fatCalories => fatGrams * 9.0;
}
