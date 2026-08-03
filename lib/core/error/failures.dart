import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();
  
  String get message;
  
  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  @override
  final String message;
  final int? statusCode;

  const ServerFailure(this.message, [this.statusCode]);

  @override
  List<Object?> get props => [message, statusCode];
}

class NetworkFailure extends Failure {
  @override
  final String message;

  const NetworkFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class CacheFailure extends Failure {
  @override
  final String message;

  const CacheFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class ValidationFailure extends Failure {
  @override
  final String message;

  const ValidationFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthenticationFailure extends Failure {
  @override
  final String message;

  const AuthenticationFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class UnknownFailure extends Failure {
  @override
  final String message;

  const UnknownFailure(this.message);

  @override
  List<Object?> get props => [message];
}
