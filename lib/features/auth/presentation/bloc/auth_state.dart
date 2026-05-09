import 'package:equatable/equatable.dart';
import 'package:sentra_pay/features/auth/domain/entities/user_session.dart';


abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthConsentRequired extends AuthState {
  final String phoneNumber;
  const AuthConsentRequired({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

class AuthFraudDetected extends AuthState {
  final String reason;
  const AuthFraudDetected({required this.reason});

  @override
  List<Object?> get props => [reason];
}

class AuthLoading extends AuthState {
  final String? message;
  const AuthLoading({this.message});

  @override
  List<Object?> get props => [message];
}

class AuthAwaitingCallback extends AuthState {
  final String authorizationUrl;

  const AuthAwaitingCallback({required this.authorizationUrl});

  @override
  List<Object?> get props => [authorizationUrl];
}

class AuthVerified extends AuthState {}

class AuthKycAutoFilling extends AuthState {
  final String message;
  const AuthKycAutoFilling({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthDeviceBinding extends AuthState {
  final String message;
  const AuthDeviceBinding({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthSuccess extends AuthState {
  final UserSession userSession;
  const AuthSuccess({required this.userSession});

  @override
  List<Object?> get props => [userSession];
}

class AuthDeviceBound extends AuthState {}

class AuthVerificationFailed extends AuthState {
  final String message;
  const AuthVerificationFailed({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}
