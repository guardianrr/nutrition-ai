import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/usecases/sign_in_with_email.dart';
import '../../application/usecases/register_with_email.dart';
import '../../application/usecases/sign_out.dart';
import '../../application/usecases/sign_in_with_google.dart';
import '../../application/usecases/sign_in_with_apple.dart';
import '../../application/usecases/send_password_reset.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../infrastructure/repositories/auth_repository_impl.dart';
import '../../../../shared/supabase/supabase_service.dart';

// Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    supabaseService: SupabaseService.instance,
  );
});

// Use Case Providers
final signInWithEmailProvider = Provider<SignInWithEmail>((ref) {
  return SignInWithEmail(ref.watch(authRepositoryProvider));
});

final registerWithEmailProvider = Provider<RegisterWithEmail>((ref) {
  return RegisterWithEmail(ref.watch(authRepositoryProvider));
});

final signOutProvider = Provider<SignOut>((ref) {
  return SignOut(ref.watch(authRepositoryProvider));
});

final signInWithGoogleProvider = Provider<SignInWithGoogle>((ref) {
  return SignInWithGoogle(ref.watch(authRepositoryProvider));
});

final signInWithAppleProvider = Provider<SignInWithApple>((ref) {
  return SignInWithApple(ref.watch(authRepositoryProvider));
});

final sendPasswordResetProvider = Provider<SendPasswordReset>((ref) {
  return SendPasswordReset(ref.watch(authRepositoryProvider));
});

// Auth State Provider
enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.error;
}

class AuthNotifier extends StateNotifier<AuthState> {
  final SignInWithEmail _signInWithEmail;
  final RegisterWithEmail _registerWithEmail;
  final SignOut _signOut;
  final SignInWithGoogle _signInWithGoogle;
  final SignInWithApple _signInWithApple;
  final SendPasswordReset _sendPasswordReset;
  final AuthRepository _repository;

  AuthNotifier({
    required SignInWithEmail signInWithEmail,
    required RegisterWithEmail registerWithEmail,
    required SignOut signOut,
    required SignInWithGoogle signInWithGoogle,
    required SignInWithApple signInWithApple,
    required SendPasswordReset sendPasswordReset,
    required AuthRepository repository,
  })  : _signInWithEmail = signInWithEmail,
        _registerWithEmail = registerWithEmail,
        _signOut = signOut,
        _signInWithGoogle = signInWithGoogle,
        _signInWithApple = signInWithApple,
        _sendPasswordReset = sendPasswordReset,
        _repository = repository,
        super(const AuthState()) {
    _initAuthState();
  }

  void _initAuthState() {
    _repository.authStateChanges.listen((user) {
      if (user != null) {
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        );
      } else {
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
        );
      }
    });
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _signInWithEmail(AuthParams(email: email, password: password));
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (user) => state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ),
    );
  }

  Future<void> registerWithEmail(String email, String password, {String? displayName}) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _registerWithEmail(RegisterParams(
      email: email,
      password: password,
      displayName: displayName,
    ));
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (user) => state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ),
    );
  }

  Future<void> signOut() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _signOut();
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (_) => state = state.copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
      ),
    );
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _signInWithGoogle();
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (user) => state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ),
    );
  }

  Future<void> signInWithApple() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _signInWithApple();
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (user) => state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ),
    );
  }

  Future<void> sendPasswordReset(String email) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    final result = await _sendPasswordReset(email);
    
    result.fold(
      (failure) => state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: failure.message,
      ),
      (_) => state = state.copyWith(status: AuthStatus.initial),
    );
  }

  void clearError() {
    state = state.copyWith(
      status: state.user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated,
      errorMessage: null,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    signInWithEmail: ref.watch(signInWithEmailProvider),
    registerWithEmail: ref.watch(registerWithEmailProvider),
    signOut: ref.watch(signOutProvider),
    signInWithGoogle: ref.watch(signInWithGoogleProvider),
    signInWithApple: ref.watch(signInWithAppleProvider),
    sendPasswordReset: ref.watch(sendPasswordResetProvider),
    repository: ref.watch(authRepositoryProvider),
  );
});
