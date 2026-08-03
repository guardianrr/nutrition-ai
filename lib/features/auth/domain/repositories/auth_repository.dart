import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

enum AuthProvider {
  email,
  google,
  apple,
}

class AuthParams {
  final String email;
  final String password;

  const AuthParams({
    required this.email,
    required this.password,
  });
}

class RegisterParams {
  final String email;
  final String password;
  final String? displayName;

  const RegisterParams({
    required this.email,
    required this.password,
    this.displayName,
  });
}

abstract class AuthRepository {
  // Get current user stream
  Stream<User?> get authStateChanges;

  // Get current user
  Future<Either<Failure, User?>> getCurrentUser();

  // Email/Password Authentication
  Future<Either<Failure, User>> signInWithEmail(AuthParams params);
  Future<Either<Failure, User>> registerWithEmail(RegisterParams params);
  Future<Either<Failure, void>> signOut();
  Future<Either<Failure, void>> sendPasswordResetEmail(String email);

  // Social Authentication
  Future<Either<Failure, User>> signInWithGoogle();
  Future<Either<Failure, User>> signInWithApple();

  // Session Management
  Future<Either<Failure, void>> refreshSession();
}
