import 'package:equatable/equatable.dart';

abstract class SecurityEvent extends Equatable {
  const SecurityEvent();

  @override
  List<Object> get props => [];
}

class CheckPreAuthEvent extends SecurityEvent {
  final String phoneNumber;
  final double transactionAmount;

  const CheckPreAuthEvent({
    required this.phoneNumber,
    required this.transactionAmount,
  });

  @override
  List<Object> get props => [phoneNumber, transactionAmount];
}

class CheckGeofenceEvent extends SecurityEvent {
  final String phoneNumber;
  final double latitude;
  final double longitude;
  final double radius;

  const CheckGeofenceEvent({
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.radius,
  });

  @override
  List<Object> get props => [phoneNumber, latitude, longitude, radius];
}
