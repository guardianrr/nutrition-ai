import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nutrition_app/core/error/failures.dart';
import 'package:nutrition_app/features/auth/application/usecases/register_with_email.dart';
import 'package:nutrition_app/features/auth/domain/entities/user.dart';
import 'package:nutrition_app/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepository;
  late RegisterWithEmail useCase;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = RegisterWithEmail(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tDisplayName = 'Test User';
  final tParams = RegisterParams(
    email: tEmail,
    password: tPassword,
    displayName: tDisplayName,
  );
  final tUser = User(
    id: '1',
    email: tEmail,
    displayName: tDisplayName,
    createdAt: DateTime.now(),
  );

  test('should call repository with correct params', () async {
    // Arrange
    when(() => mockRepository.registerWithEmail(tParams))
        .thenAnswer((_) async => const Right(tUser));

    // Act
    await useCase(tParams);

    // Assert
    verify(() => mockRepository.registerWithEmail(tParams)).called(1);
  });

  test('should return User on successful registration', () async {
    // Arrange
    when(() => mockRepository.registerWithEmail(tParams))
        .thenAnswer((_) async => const Right(tUser));

    // Act
    final result = await useCase(tParams);

    // Assert
    expect(result, const Right(tUser));
  });

  test('should return AuthenticationFailure on email already in use', () async {
    // Arrange
    const tFailure = AuthenticationFailure('Email already in use');
    when(() => mockRepository.registerWithEmail(tParams))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase(tParams);

    // Assert
    expect(result, const Left(tFailure));
  });
}
