import 'package:dartz/dartz.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failures.dart';
import '../../../../shared/supabase/supabase_service.dart';
import '../../domain/entities/user.dart' as domain;
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseService _supabaseService;
  final GoogleSignIn _googleSignIn;

  AuthRepositoryImpl({
    required SupabaseService supabaseService,
    GoogleSignIn? googleSignIn,
  })  : _supabaseService = supabaseService,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  @override
  Stream<domain.User?> get authStateChanges {
    return _supabaseService.auth.onAuthStateChange.map((data) {
      final session = data.session;
      if (session == null) return null;
      return _mapSupabaseUserToUser(session.user);
    });
  }

  @override
  Future<Either<Failure, domain.User?>> getCurrentUser() async {
    try {
      final user = _supabaseService.auth.currentUser;
      if (user == null) {
        return const Right(null);
      }
      return Right(_mapSupabaseUserToUser(user));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, domain.User>> signInWithEmail(AuthParams params) async {
    try {
      final response = await _supabaseService.auth.signInWithPassword(
        email: params.email,
        password: params.password,
      );

      final user = response.user;
      if (user == null) {
        return const Left(AuthenticationFailure('Sign in failed'));
      }

      return Right(_mapSupabaseUserToUser(user));
    } on AuthException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, domain.User>> registerWithEmail(RegisterParams params) async {
    try {
      final response = await _supabaseService.auth.signUp(
        email: params.email,
        password: params.password,
        data: params.displayName != null ? {'display_name': params.displayName} : null,
        emailRedirectTo: null, // Disable email redirect for testing
      );

      final user = response.user;
      if (user == null) {
        return const Left(AuthenticationFailure('Registration failed'));
      }

      return Right(_mapSupabaseUserToUser(user));
    } on AuthException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _supabaseService.auth.signOut();
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail(String email) async {
    try {
      await _supabaseService.auth.resetPasswordForEmail(email);
      return const Right(null);
    } on AuthException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, domain.User>> signInWithGoogle() async {
    // Google Sign-In requires proper OAuth setup which is complex on web
    // For now, return an error indicating this needs mobile or proper OAuth
    return const Left(AuthenticationFailure('Google Sign-In requires mobile app or proper OAuth setup'));
  }

  @override
  Future<Either<Failure, domain.User>> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthResponse = await _supabaseService.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: credential.identityToken ?? '',
      );

      final user = oauthResponse.user;
      if (user == null) {
        return const Left(AuthenticationFailure('Apple sign in failed'));
      }

      return Right(_mapSupabaseUserToUser(user));
    } on AuthException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> refreshSession() async {
    try {
      await _supabaseService.auth.refreshSession();
      return const Right(null);
    } on AuthException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  domain.User _mapSupabaseUserToUser(User supabaseUser) {
    final metadata = supabaseUser.userMetadata ?? {};
    return domain.User(
      id: supabaseUser.id,
      email: supabaseUser.email ?? '',
      displayName: metadata['display_name'] as String?,
      avatarUrl: metadata['avatar_url'] as String?,
      createdAt: supabaseUser.createdAt is DateTime 
          ? supabaseUser.createdAt as DateTime
          : DateTime.now(),
      updatedAt: supabaseUser.updatedAt is DateTime
          ? supabaseUser.updatedAt as DateTime
          : null,
      emailVerified: supabaseUser.emailConfirmedAt != null,
    );
  }
}
