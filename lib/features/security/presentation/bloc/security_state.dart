import 'package:equatable/equatable.dart';
import '../../domain/entities/risk_assessment.dart';
import '../../domain/entities/geofence_result.dart';

abstract class SecurityState extends Equatable {
  const SecurityState();

  @override
  List<Object?> get props => [];
}

class SecurityInitial extends SecurityState {}

class SecurityLoading extends SecurityState {}

class SecurityLoaded extends SecurityState {
  final RiskAssessment riskAssessment;

  const SecurityLoaded(this.riskAssessment);

  @override
  List<Object?> get props => [riskAssessment];
}

class GeofenceLoaded extends SecurityState {
  final GeofenceResult result;

  const GeofenceLoaded(this.result);

  @override
  List<Object?> get props => [result];
}

class SecurityError extends SecurityState {
  final String message;

  const SecurityError(this.message);

  @override
  List<Object?> get props => [message];
}
