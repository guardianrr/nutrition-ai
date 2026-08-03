import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nutrition_app/core/error/failures.dart';
import 'package:nutrition_app/features/auth/application/usecases/sign_in_with_email.dart';
import 'package:nutrition_app/features/auth/domain/entities/user.dart';
import 'package:nutrition_app/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepository;
  late SignInWithEmail useCase;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = SignInWithEmail(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  final tParams = AuthParams(email: tEmail, password: tPassword);
  final tUser = User(
    id: '1',
    email: tEmail,
    createdAt: DateTime.now(),
  );

  test('should call repository with correct params', () async {
    // Arrange
    when(() => mockRepository.signInWithEmail(tParams))
        .thenAnswer((_) async => const Right(tUser));

    // Act
    await useCase(tParams);

    // Assert
    verify(() => mockRepository.signInWithEmail(tParams)).called(1);
  });

  test('should return User on successful sign in', () async {
    // Arrange
    when(() => mockRepository.signInWithEmail(tParams))
        .thenAnswer((_) async => const Right(tUser));

    // Act
    final result = await useCase(tParams);

    // Assert
    expect(result, const Right(tUser));
  });

  test('should return AuthenticationFailure on invalid credentials', () async {
    // Arrange
    const tFailure = AuthenticationFailure('Invalid credentials');
    when(() => mockRepository.signInWithEmail(tParams))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase(tParams);

    // Assert
    expect(result, const Left(tFailure));
  });

  test('should return UnknownFailure on unexpected error', () async {
    // Arrange
    const tFailure = UnknownFailure('Unexpected error');
    when(() => mockRepository.signInWithEmail(tParams))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase(tParams);

    // Assert
    expect(result, const Left(tFailure));
  });
}
