import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/daily_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';

class GetDailySummary {
  final DashboardRepository repository;

  GetDailySummary(this.repository);

  Future<Either<Failure, DailySummary>> call(DateTime date) async {
    final result = await repository.getDailySummary(date);
    
    // If summary doesn't exist, create one
    return result.fold(
      (failure) async {
        if (failure is ValidationFailure) {
          return await repository.createDailySummary(date);
        }
        return Left(failure);
      },
      (summary) => Right(summary),
    );
  }
}
