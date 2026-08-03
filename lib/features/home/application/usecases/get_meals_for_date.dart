import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/dashboard_repository.dart';

class GetMealsForDate {
  final DashboardRepository repository;

  GetMealsForDate(this.repository);

  Future<Either<Failure, List<Meal>>> call(DateTime date) {
    return repository.getMealsForDate(date);
  }
}
