import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class InitSilentVerifyEvent extends AuthEvent {
  final String phoneNumber;

  const InitSilentVerifyEvent({required this.phoneNumber});

  @override
  List<Object> get props => [phoneNumber];
}

class GiveConsentEvent extends AuthEvent {
  final String phoneNumber;

  const GiveConsentEvent({required this.phoneNumber});

  @override
  List<Object> get props => [phoneNumber];
}

class HandleDeepLinkCallbackEvent extends AuthEvent {
  final Uri uri;

  const HandleDeepLinkCallbackEvent({required this.uri});

  @override
  List<Object> get props => [uri];
}

class BindDeviceEvent extends AuthEvent {
  const BindDeviceEvent();
}

class ResetAuthEvent extends AuthEvent {
  const ResetAuthEvent();
}
