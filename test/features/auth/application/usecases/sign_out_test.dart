import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nutrition_app/core/error/failures.dart';
import 'package:nutrition_app/features/auth/application/usecases/sign_out.dart';
import 'package:nutrition_app/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepository;
  late SignOut useCase;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = SignOut(mockRepository);
  });

  test('should call repository signOut', () async {
    // Arrange
    when(() => mockRepository.signOut())
        .thenAnswer((_) async => const Right(null));

    // Act
    await useCase();

    // Assert
    verify(() => mockRepository.signOut()).called(1);
  });

  test('should return Right(null) on successful sign out', () async {
    // Arrange
    when(() => mockRepository.signOut())
        .thenAnswer((_) async => const Right(null));

    // Act
    final result = await useCase();

    // Assert
    expect(result, const Right(null));
  });

  test('should return Failure on sign out error', () async {
    // Arrange
    const tFailure = UnknownFailure('Sign out failed');
    when(() => mockRepository.signOut())
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase();

    // Assert
    expect(result, const Left(tFailure));
  });
}
