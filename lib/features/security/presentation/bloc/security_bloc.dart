import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_pre_auth_usecase.dart';
import '../../domain/usecases/check_geofence_usecase.dart';
import 'security_event.dart';
import 'security_state.dart';

class SecurityBloc extends Bloc<SecurityEvent, SecurityState> {
  final CheckPreAuthUseCase checkPreAuthUseCase;
  final CheckGeofenceUseCase checkGeofenceUseCase;

  SecurityBloc({
    required this.checkPreAuthUseCase,
    required this.checkGeofenceUseCase,
  }) : super(SecurityInitial()) {
    on<CheckPreAuthEvent>(_onCheckPreAuth);
    on<CheckGeofenceEvent>(_onCheckGeofence);
  }

  Future<void> _onCheckPreAuth(
    CheckPreAuthEvent event,
    Emitter<SecurityState> emit,
  ) async {
    emit(SecurityLoading());
    final result = await checkPreAuthUseCase(PreAuthParams(
      phoneNumber: event.phoneNumber,
      transactionAmount: event.transactionAmount,
    ));
    result.fold(
      (failure) => emit(SecurityError(failure.message)),
      (riskAssessment) => emit(SecurityLoaded(riskAssessment)),
    );
  }

  Future<void> _onCheckGeofence(
    CheckGeofenceEvent event,
    Emitter<SecurityState> emit,
  ) async {
    emit(SecurityLoading());
    final result = await checkGeofenceUseCase(CheckGeofenceParams(
      phoneNumber: event.phoneNumber,
      latitude: event.latitude,
      longitude: event.longitude,
      radius: event.radius,
    ));
    result.fold(
      (failure) => emit(SecurityError(failure.message)),
      (geofenceResult) => emit(GeofenceLoaded(geofenceResult)),
    );
  }
}
