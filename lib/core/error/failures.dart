import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Generic server / backend error.
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Local cache / shared_preferences error.
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// SQLite database error.
class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

/// No connectivity or connection timeout.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Silent Auth or Device Bind flow failure.
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

/// KYC identity verification failure.
class KycFailure extends Failure {
  const KycFailure(super.message);
}

/// Input validation failure (e.g. malformed phone number).
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
