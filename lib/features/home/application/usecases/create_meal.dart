import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/dashboard_repository.dart';

class CreateMeal {
  final DashboardRepository repository;

  CreateMeal(this.repository);

  Future<Either<Failure, Meal>> call(Meal meal) {
    return repository.createMeal(meal);
  }
}
